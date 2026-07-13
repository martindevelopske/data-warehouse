#!/usr/bin/env python3
"""
Direct Oracle → ClickHouse bulk loader.

Reads only the schemas declared in sources.yml. Routes each table to the
correct raw.* MergeTree table using the generated connector JSON files.
Bypasses Debezium/Kafka entirely, so ALL_OBJECTS scanning is skipped and
only the declared schema tables are touched.

Usage:
  python3 generator/bulk_load.py <source_name> [--workers N] [--batch N]
"""
import argparse
import datetime
import json
import os
import sys
import time
import urllib.parse
import urllib.request
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path

import yaml

ROOT = Path(__file__).parent.parent
CLICKHOUSE_URL = os.environ.get('CLICKHOUSE_URL', 'http://localhost:8123')


def build_table_map(source_name: str) -> dict:
    """
    Read generated connector JSONs and return:
      { (schema, table): 'raw.GIB_tq_gis_high' }
    """
    routing: dict = {}
    deb_dir = ROOT / 'generated' / 'debezium'
    for f in sorted(deb_dir.glob(f'connector_{source_name}_*.json')):
        cfg = json.loads(f.read_text())['config']
        # topic.prefix "raw_GIB_tq_gis_high" → CH table "raw.GIB_tq_gis_high"
        ch_table = 'raw.' + cfg['topic.prefix'][4:]   # strip leading "raw_"
        for entry in cfg.get('table.include.list', '').split(','):
            entry = entry.strip()
            if '.' in entry:
                schema_part, table_part = entry.split('.', 1)
                routing[(schema_part.lower(), table_part.lower())] = ch_table
    return routing


def ch_query(sql: str) -> None:
    """Run a non-SELECT statement against ClickHouse."""
    url = f'{CLICKHOUSE_URL}/?query={urllib.parse.quote(sql)}'
    req = urllib.request.Request(url, method='POST')
    with urllib.request.urlopen(req, timeout=60) as resp:
        if resp.status >= 400:
            raise RuntimeError(f'ClickHouse error: {resp.read().decode()[:400]}')


def ch_delete(ch_table: str, table: str) -> None:
    """Delete all existing rows for a source_table before re-loading."""
    ch_query(f"DELETE FROM {ch_table} WHERE source_table = '{table}'")


def ch_insert(ch_table: str, rows: list) -> None:
    """Bulk-insert a list of row-dicts into a ClickHouse MergeTree table."""
    body = '\n'.join(
        json.dumps(r, ensure_ascii=False, default=str) for r in rows
    ).encode('utf-8')
    sql = f'INSERT INTO {ch_table} (source_table,op,after_data,before_data,ts_ms) FORMAT JSONEachRow'
    url = f'{CLICKHOUSE_URL}/?query={urllib.parse.quote(sql)}'
    req = urllib.request.Request(url, data=body, method='POST',
                                 headers={'Content-Type': 'application/x-ndjson'})
    with urllib.request.urlopen(req, timeout=120) as resp:
        if resp.status >= 400:
            raise RuntimeError(f'ClickHouse insert failed: {resp.read().decode()[:400]}')


def oracle_value(v):
    """Convert an Oracle cursor value to a JSON-serialisable Python type."""
    if v is None:
        return None
    # LOB (CLOB, BLOB, NCLOB)
    if hasattr(v, 'read'):
        try:
            data = v.read()
            if isinstance(data, bytes):
                return data.decode('utf-8', errors='replace')
            return data
        except Exception:
            return None
    # Date / timestamp
    if isinstance(v, (datetime.datetime, datetime.date)):
        return v.isoformat()
    # Interval
    if isinstance(v, datetime.timedelta):
        return str(v)
    return v


def load_table(source: dict, schema: str, table: str,
               ch_table: str, batch_size: int, reset: bool = False) -> tuple:
    """
    Load one Oracle table into ClickHouse.
    Returns (key, rows_loaded, error_or_None).
    """
    key = f'{schema}.{table}'
    try:
        import oracledb
        s = source

        if reset:
            ch_delete(ch_table, table)

        dsn = oracledb.makedsn(
            s['host'], s.get('port', 1521),
            service_name=s.get('extra', {}).get('service_name', s['database'])
        )
        conn = oracledb.connect(user=s['user'], password=s['password'], dsn=dsn)
        cur = conn.cursor()
        cur.arraysize = batch_size

        # Fetch column names in definition order
        cur.execute(
            'SELECT column_name FROM all_tab_columns '
            'WHERE owner = :o AND table_name = :t ORDER BY column_id',
            o=schema.upper(), t=table.upper()
        )
        cols = [r[0].lower() for r in cur.fetchall()]
        if not cols:
            conn.close()
            return key, 0, None

        ts_ms = int(time.time() * 1000)
        # Quote identifiers to handle names with spaces or reserved words
        cur.execute(f'SELECT * FROM "{schema.upper()}"."{table.upper()}"')

        total = 0
        while True:
            raw_batch = cur.fetchmany(batch_size)
            if not raw_batch:
                break

            ch_rows = []
            for row in raw_batch:
                payload: dict = {
                    '__table': table,
                    '__op':    'r',
                    '__ts_ms': ts_ms,
                    '__before': '',
                }
                for col, val in zip(cols, row):
                    payload[col] = oracle_value(val)

                after_json = json.dumps(payload, ensure_ascii=False, default=str)
                ch_rows.append({
                    'source_table': table,
                    'op':           'r',
                    'after_data':   after_json,
                    'before_data':  '',
                    'ts_ms':        ts_ms,
                })

            ch_insert(ch_table, ch_rows)
            total += len(raw_batch)

        conn.close()
        return key, total, None

    except Exception as exc:
        return key, 0, str(exc)


def main():
    ap = argparse.ArgumentParser(description='Bulk-load Oracle → ClickHouse')
    ap.add_argument('source_name', help='Name from sources.yml (e.g. GIB)')
    ap.add_argument('--workers', type=int, default=8,
                    help='Parallel Oracle connections (default 8)')
    ap.add_argument('--batch',   type=int, default=5000,
                    help='JDBC fetch size per round-trip (default 5000)')
    ap.add_argument('--tables',  default='',
                    help='Comma-separated schema.table list (default: all)')
    ap.add_argument('--reset',   action='store_true',
                    help='Delete existing raw rows before inserting (loses CDC history)')
    args = ap.parse_args()

    sources_file = ROOT / 'generator' / 'sources.yml'
    sources = yaml.safe_load(sources_file.read_text())['sources']
    source  = next((s for s in sources if s['name'] == args.source_name), None)
    if not source:
        print(f'ERROR: source "{args.source_name}" not found in sources.yml')
        sys.exit(1)

    table_map = build_table_map(args.source_name)
    if not table_map:
        print('ERROR: no table mapping found — run generator/generate.py first')
        sys.exit(1)

    tables = sorted(table_map.items())   # [((schema, table), ch_table), ...]

    if args.tables:
        allowed = set(t.strip().lower() for t in args.tables.split(',') if t.strip())
        tables = [item for item in tables if f'{item[0][0]}.{item[0][1]}' in allowed]

    print(f'Bulk-loading {len(tables)} tables from {args.source_name} '
          f'with {args.workers} workers (batch={args.batch:,})',
          flush=True)

    start      = time.time()
    done       = 0
    errors     = 0
    total_rows = 0

    with ThreadPoolExecutor(max_workers=args.workers) as pool:
        futures = {
            pool.submit(load_table, source, schema, table, ch_table, args.batch, args.reset): (schema, table)
            for (schema, table), ch_table in tables
        }
        for fut in as_completed(futures):
            key, rows, err = fut.result()
            done += 1
            if err:
                errors += 1
                print(f'  ✕  {key}: {err}', flush=True)
            elif rows > 0:
                total_rows += rows
                print(f'  ✓  {key}: {rows:,} rows', flush=True)

            if done % 25 == 0 or done == len(tables):
                elapsed = time.time() - start
                print(
                    f'  [{done}/{len(tables)}] {total_rows:,} rows | '
                    f'{errors} errors | {elapsed:.0f}s elapsed',
                    flush=True
                )

    elapsed = time.time() - start
    print(f'\nDone: {done} tables | {errors} errors | '
          f'{total_rows:,} rows | {elapsed:.0f}s')
    if errors:
        sys.exit(1)


if __name__ == '__main__':
    main()
