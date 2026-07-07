#!/usr/bin/env python3
"""
Data Pipeline Generator

Reads sources.yml, introspects each source database via its dialect,
and generates:
  - Debezium connector configs  (one per source+schema+volume_class)
  - ClickHouse SQL              (one generic landing table per topic)
  - dbt staging + mart models   (one pair per table)

Topic naming: {source_name}_{schema}_{volume_class}
  e.g. insurance_public_reference, claims_oracle_claims_high

Usage:
  python3 generate.py [--sources path/to/sources.yml]
"""

import json
import os
import stat
import sys
from collections import defaultdict
from pathlib import Path

import yaml

sys.path.insert(0, str(Path(__file__).parent))
from dialects.registry import get_dialect

# ── Paths ─────────────────────────────────────────────────────────────────────
BASE_DIR = Path(__file__).parent.parent
OUT_DIR  = BASE_DIR / 'generated'
DBT_DIR  = BASE_DIR / 'dbt'

# Inside Docker network — used in generated Debezium + ClickHouse configs
KAFKA_BOOTSTRAP = 'kafka:9092'

VOLUME_THRESHOLDS = {
    'high':   10_000,
    'medium':  1_000,
    'low':       100,
}

# ── Volume classification ─────────────────────────────────────────────────────

def classify(writes: int) -> str:
    for cls, threshold in VOLUME_THRESHOLDS.items():
        if writes >= threshold:
            return cls
    return 'reference'

def safe_name(name: str) -> str:
    """Replace whitespace and other dbt-invalid chars with underscores."""
    import re
    return re.sub(r'[^a-zA-Z0-9_]', '_', name)

def quote_col(name: str) -> str:
    """Backtick-quote a column name if it contains characters invalid in bare identifiers."""
    import re
    if re.search(r'[^a-zA-Z0-9_]', name):
        return f'`{name}`'
    return name

# ── Type → ClickHouse JSON extractor ─────────────────────────────────────────

def json_extractor(col: str, normalised_type: str) -> str:
    src = "if(op = 'd', before_data, after_data)"
    mapping = {
        'integer':          f"JSONExtractInt({src}, '{col}')",
        'bigint':           f"JSONExtractInt({src}, '{col}')",
        'smallint':         f"JSONExtractInt({src}, '{col}')",
        'numeric':          f"JSONExtractFloat({src}, '{col}')",
        'real':             f"JSONExtractFloat({src}, '{col}')",
        'double precision': f"JSONExtractFloat({src}, '{col}')",
        'boolean':          f"JSONExtractUInt({src}, '{col}')",
    }
    return mapping.get(normalised_type, f"JSONExtractString({src}, '{col}')")

# ── Introspect one source ─────────────────────────────────────────────────────

def introspect_source(source: dict) -> dict:
    """
    Returns:
      { (schema, table): { columns, pk, writes, vol_class } }
    """
    dialect  = get_dialect(source)
    schemas  = source.get('schemas', [])
    conn     = dialect.connect()

    tables   = dialect.get_tables(conn, schemas)
    cols_map = dialect.get_columns(conn, schemas)
    pk_map   = dialect.get_primary_keys(conn, schemas)
    stats    = dialect.get_write_stats(conn, schemas)

    conn.close()

    catalog = {}
    for schema, table in tables:
        cols   = cols_map.get((schema, table), [])
        pk     = pk_map.get((schema, table), cols[0][0] if cols else 'id')
        writes = stats.get((schema, table), 0)
        catalog[(schema, table)] = {
            'columns':   cols,
            'pk':        pk,
            'writes':    writes,
            'vol_class': classify(writes),
        }
    return catalog

# ── Group into topics ─────────────────────────────────────────────────────────

def group_by_topic(source_name: str, catalog: dict) -> dict:
    """{ (source_name, schema, vol_class): [table, ...] }"""
    groups = defaultdict(list)
    for (schema, table), meta in catalog.items():
        groups[(source_name, schema, meta['vol_class'])].append(table)
    return {k: sorted(v) for k, v in sorted(groups.items())}

def topic_name(source_name: str, schema: str, vol_class: str) -> str:
    return f"{source_name}_{schema}_{vol_class}"

# ── Generate: Debezium connectors ─────────────────────────────────────────────

def gen_debezium(source: dict, catalog: dict) -> None:
    out = OUT_DIR / 'debezium'
    out.mkdir(parents=True, exist_ok=True)

    dialect     = get_dialect(source)
    source_name = source['name']
    groups      = group_by_topic(source_name, catalog)

    for (src_name, schema, vol_class), tables in groups.items():
        safe   = f"{src_name}_{schema}_{vol_class}"
        topic  = topic_name(src_name, schema, vol_class)
        prefix = f"raw_{safe}"

        # DB-specific base config from the dialect
        base = dialect.base_connector_config()

        # Override slot name to be per-connector (Postgres-specific, ignored by other DBs)
        if 'slot.name' in base:
            base['slot.name'] = f"deb_{safe}"

        config = {
            "name": f"connector_{safe}",
            "config": {
                "connector.class": dialect.connector_class(),
                **base,
                "topic.prefix": prefix,
                "table.include.list": ','.join(
                    f"{schema}.{t}" for t in tables
                ),
                # Route all per-table topics → one topic per source+schema+vol_class
                "transforms": "router,unwrap",
                "transforms.router.type": "io.debezium.transforms.ByLogicalTableRouter",
                "transforms.router.topic.regex": f"{prefix}\\.{schema}\\..+",
                "transforms.router.topic.replacement": topic,
                # Flatten envelope; embed __op, __ts_ms, __before, __table
                "transforms.unwrap.type": "io.debezium.transforms.ExtractNewRecordState",
                "transforms.unwrap.add.fields": "op,ts_ms,before,table",
                "transforms.unwrap.drop.tombstones": "false",
                "key.converter": "org.apache.kafka.connect.json.JsonConverter",
                "key.converter.schemas.enable": "false",
                "value.converter": "org.apache.kafka.connect.json.JsonConverter",
                "value.converter.schemas.enable": "false",
            }
        }

        path = out / f"connector_{safe}.json"
        path.write_text(json.dumps(config, indent=2))
        print(f"  [debezium] connector_{safe}.json  topic={topic}  ({len(tables)} tables: {', '.join(tables)})")

# ── Generate: ClickHouse SQL ──────────────────────────────────────────────────

def gen_clickhouse(all_groups: dict) -> None:
    """all_groups: merged group_by_topic output across all sources."""
    out = OUT_DIR / 'clickhouse'
    out.mkdir(parents=True, exist_ok=True)

    source_names = sorted({src_name for (src_name, _, _) in all_groups})
    db_lines = ["CREATE DATABASE IF NOT EXISTS raw;"]
    for sn in source_names:
        sn_l = sn.lower()
        db_lines.append(f"CREATE DATABASE IF NOT EXISTS {sn_l}_staging;")
        db_lines.append(f"CREATE DATABASE IF NOT EXISTS {sn_l}_marts;")

    setup = [
        "-- Auto-generated by generator/generate.py",
        *db_lines,
        "",
    ]

    for (src_name, schema, vol_class), tables in sorted(all_groups.items()):
        safe  = f"{src_name}_{schema}_{vol_class}"
        topic = topic_name(src_name, schema, vol_class)
        cg    = f"ch_{safe}"

        setup.append(f"\n-- ─── {safe}  ({len(tables)} tables: {', '.join(tables)}) ───")

        setup.append(f"""\
CREATE TABLE IF NOT EXISTS raw.{safe}_queue (
  payload String
) ENGINE = Kafka('{KAFKA_BOOTSTRAP}', '{topic}', '{cg}', 'JSONAsString');""")

        setup.append(f"""\
CREATE TABLE IF NOT EXISTS raw.{safe} (
  source_table  String,
  op            String,
  after_data    String,
  before_data   String,
  ts_ms         UInt64,
  received_at   DateTime DEFAULT now()
) ENGINE = MergeTree()
PARTITION BY toYYYYMM(received_at)
ORDER BY (source_table, ts_ms);""")

        setup.append(f"""\
CREATE MATERIALIZED VIEW IF NOT EXISTS raw.{safe}_mv
TO raw.{safe} AS
SELECT
  JSONExtractString(payload, '__table')  AS source_table,
  JSONExtractString(payload, '__op')     AS op,
  payload                                AS after_data,
  JSONExtractString(payload, '__before') AS before_data,
  JSONExtractUInt(payload, '__ts_ms')    AS ts_ms
FROM raw.{safe}_queue;
""")

    (out / 'setup.sql').write_text('\n'.join(setup))
    print(f"  [clickhouse] setup.sql ({len(all_groups)} topics)")

# ── Generate: ClickHouse teardown ─────────────────────────────────────────────

def gen_clickhouse_teardown(all_groups: dict) -> None:
    out = OUT_DIR / 'clickhouse'
    out.mkdir(parents=True, exist_ok=True)

    lines = ["-- Auto-generated teardown: drops all generated ClickHouse objects"]
    for (src_name, schema, vol_class), _ in sorted(all_groups.items()):
        safe = f"{src_name}_{schema}_{vol_class}"
        lines.append(f"DROP VIEW  IF EXISTS raw.{safe}_mv;")
        lines.append(f"DROP TABLE IF EXISTS raw.{safe}_queue;")
        lines.append(f"DROP TABLE IF EXISTS raw.{safe};")

    (out / 'teardown.sql').write_text('\n'.join(lines))
    print(f"  [clickhouse] teardown.sql")

# ── Generate: dbt models ──────────────────────────────────────────────────────

def gen_dbt(source_name: str, catalog: dict) -> None:
    stg_dir  = DBT_DIR / 'models' / source_name / 'staging'
    mart_dir = DBT_DIR / 'models' / source_name / 'marts'
    stg_dir.mkdir(parents=True, exist_ok=True)
    mart_dir.mkdir(parents=True, exist_ok=True)

    for (schema, table), meta in sorted(catalog.items()):
        vol_class  = meta['vol_class']
        raw_tbl    = f"raw.{source_name}_{schema}_{vol_class}"
        columns    = meta['columns']
        pk         = meta['pk']
        model_name = safe_name(table)   # spaces → underscores for filenames / ref()

        # ── Staging model ─────────────────────────────────────────────────
        col_lines = []
        for col, dtype in columns:
            expr = json_extractor(col, dtype)
            col_lines.append(f"  {expr:<68} AS {quote_col(col)}")

        stg_sql = (
            f"-- source: {source_name}.{schema}.{table}  topic: {source_name}_{schema}_{vol_class}\n"
            "SELECT DISTINCT\n"
            + ',\n'.join(col_lines)
            + ",\n  op = 'd'                                                               AS is_deleted,\n"
            + "  op,\n"
            + "  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at\n"
            + f"FROM {raw_tbl}\n"
            + f"WHERE source_table = '{table}'\n"
            + "  AND op IN ('c', 'u', 'd', 'r')\n"
            + "  AND (after_data != '' OR before_data != '')\n"
        )
        (stg_dir / f"stg_{model_name}.sql").write_text(stg_sql)

        # ── Mart model ────────────────────────────────────────────────────
        other_cols  = [c for c, _ in columns if c != pk]
        all_cols    = [pk] + other_cols
        select_body = ',\n'.join(f"  {quote_col(c)}" for c in all_cols)

        mart_sql = (
            f"-- source: stg_{model_name}  pk: {pk}\n"
            "SELECT\n"
            + select_body + ",\n"
            + "  is_deleted,\n"
            + "  changed_at AS valid_from,\n"
            + "  COALESCE(\n"
            + "    nullIf(\n"
            + f"      leadInFrame(changed_at) OVER (\n"
            + f"        PARTITION BY {quote_col(pk)} ORDER BY changed_at\n"
            + "        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING\n"
            + "      ),\n"
            + "      toDateTime(0)\n"
            + "    ),\n"
            + "    toDateTime('2099-12-31 23:59:59')\n"
            + "  ) AS valid_to\n"
            + f"FROM {{{{ ref('stg_{model_name}') }}}}\n"
            + f"ORDER BY {quote_col(pk)}, valid_from\n"
        )
        (mart_dir / f"{model_name}_history.sql").write_text(mart_sql)
        print(f"  [dbt] stg_{model_name}.sql + {model_name}_history.sql  (pk={pk}, vol={vol_class})")

# ── Generate: dbt_project.yml ────────────────────────────────────────────────

def gen_dbt_project(source_names: list) -> None:
    """Write dbt_project.yml with a per-source schema block for every source."""
    source_blocks = ''
    for sn in sorted(source_names):
        sn_l = sn.lower()
        source_blocks += (
            f"    {sn}:\n"
            f"      staging:\n"
            f"        +materialized: view\n"
            f"        +schema: {sn_l}_staging\n"
            f"      marts:\n"
            f"        +materialized: table\n"
            f"        +schema: {sn_l}_marts\n"
        )
    content = (
        "name: insurance_dw\n"
        "version: '1.0.0'\n"
        "config-version: 2\n\n"
        "profile: insurance_dw\n\n"
        "model-paths: [\"models\"]\n"
        "target-path: \"target\"\n"
        "clean-targets: [\"target\", \"dbt_packages\"]\n\n"
        "models:\n"
        "  insurance_dw:\n"
        + source_blocks
    )
    (DBT_DIR / 'dbt_project.yml').write_text(content)
    print(f"  Wrote dbt/dbt_project.yml ({len(source_names)} source(s))")

# ── Generate: register shell script ──────────────────────────────────────────

def gen_register_script(all_groups: dict) -> None:
    deb_dir = OUT_DIR / 'debezium'
    connector_files = sorted(deb_dir.glob("connector_*.json"))

    lines = [
        "#!/bin/bash",
        "# Auto-generated: tears down old setup and registers all connectors",
        "set -e",
        'DEBEZIUM_URL="${DEBEZIUM_URL:-http://localhost:8083}"',
        "",
        "echo '── Deleting existing connectors ──'",
        'for name in $(curl -s "$DEBEZIUM_URL/connectors" | '
        'python3 -c "import sys,json; [print(x) for x in json.load(sys.stdin)]" 2>/dev/null); do',
        '  echo "  deleting $name"',
        '  curl -s -X DELETE "$DEBEZIUM_URL/connectors/$name" > /dev/null',
        "done",
        "",
        "echo '── Dropping old replication slots (Postgres) ──'",
        "docker exec dw_postgres psql -U postgres -d insurance -c \"\\",
        "  SELECT pg_drop_replication_slot(slot_name) \\",
        "  FROM pg_replication_slots \\",
        "  WHERE slot_name LIKE 'deb_%';\\",
        "\" 2>/dev/null || true",
        "",
        "echo '── Applying ClickHouse teardown ──'",
        "cat $(dirname $0)/../clickhouse/teardown.sql | docker exec -i dw_clickhouse clickhouse-client --multiquery",
        "",
        "echo '── Applying ClickHouse setup ──'",
        "cat $(dirname $0)/../clickhouse/setup.sql | docker exec -i dw_clickhouse clickhouse-client --multiquery",
        "",
        "echo '── Registering connectors ──'",
    ]

    for f in connector_files:
        lines += [
            f'echo "  registering {f.name}"',
            f'curl -s -X POST "$DEBEZIUM_URL/connectors" \\',
            f'  -H "Content-Type: application/json" \\',
            f'  -d @{f} | python3 -m json.tool',
            'echo ""',
        ]

    lines.append("\necho '── Done. Run: cd dbt && dbt run --profiles-dir . ──'")

    script_path = deb_dir / 'register.sh'
    script_path.write_text('\n'.join(lines))
    script_path.chmod(script_path.stat().st_mode | stat.S_IEXEC | stat.S_IXGRP | stat.S_IXOTH)
    print(f"  [script] generated/debezium/register.sh")

# ── Main ──────────────────────────────────────────────────────────────────────

def load_sources(path: Path) -> list:
    with open(path) as f:
        return yaml.safe_load(f)['sources']

def gen_clickhouse_source(source_name: str, groups: dict) -> None:
    """Write per-source setup_{name}.sql and teardown_{name}.sql."""
    out = OUT_DIR / 'clickhouse'
    out.mkdir(parents=True, exist_ok=True)

    sn_l = source_name.lower()
    setup = [
        f"-- Auto-generated for source: {source_name}",
        f"CREATE DATABASE IF NOT EXISTS raw;",
        f"CREATE DATABASE IF NOT EXISTS {sn_l}_staging;",
        f"CREATE DATABASE IF NOT EXISTS {sn_l}_marts;",
    ]
    teardown = [f"-- Auto-generated teardown for source: {source_name}"]

    for (src_name, schema, vol_class), tables in sorted(groups.items()):
        if src_name != source_name:
            continue
        safe  = f"{src_name}_{schema}_{vol_class}"
        topic = topic_name(src_name, schema, vol_class)
        cg    = f"ch_{safe}"

        setup.append(f"\n-- ─── {safe}  ({len(tables)} tables) ───")
        setup.append(f"""\
CREATE TABLE IF NOT EXISTS raw.{safe}_queue (
  payload String
) ENGINE = Kafka('{KAFKA_BOOTSTRAP}', '{topic}', '{cg}', 'JSONAsString');""")
        setup.append(f"""\
CREATE TABLE IF NOT EXISTS raw.{safe} (
  source_table  String,
  op            String,
  after_data    String,
  before_data   String,
  ts_ms         UInt64,
  received_at   DateTime DEFAULT now()
) ENGINE = MergeTree()
PARTITION BY toYYYYMM(received_at)
ORDER BY (source_table, ts_ms);""")
        setup.append(f"""\
CREATE MATERIALIZED VIEW IF NOT EXISTS raw.{safe}_mv
TO raw.{safe} AS
SELECT
  JSONExtractString(payload, '__table')  AS source_table,
  JSONExtractString(payload, '__op')     AS op,
  payload                                AS after_data,
  JSONExtractString(payload, '__before') AS before_data,
  JSONExtractUInt(payload, '__ts_ms')    AS ts_ms
FROM raw.{safe}_queue;
""")
        teardown.append(f"DROP VIEW  IF EXISTS raw.{safe}_mv;")
        teardown.append(f"DROP TABLE IF EXISTS raw.{safe}_queue;")
        teardown.append(f"DROP TABLE IF EXISTS raw.{safe};")

    (out / f'setup_{source_name}.sql').write_text('\n'.join(setup))
    (out / f'teardown_{source_name}.sql').write_text('\n'.join(teardown))
    print(f"  [clickhouse] setup_{source_name}.sql + teardown_{source_name}.sql")


def main():
    import argparse as _ap
    parser = _ap.ArgumentParser()
    parser.add_argument('sources_file', nargs='?', default=str(Path(__file__).parent / 'sources.yml'))
    parser.add_argument('--source', default='', help='Only process this source by name')
    args = parser.parse_args()

    sources_file = Path(args.sources_file)
    sources = load_sources(sources_file)
    print(f"Loaded {len(sources)} source(s) from {sources_file}\n")

    if args.source:
        sources = [s for s in sources if s['name'] == args.source]
        if not sources:
            print(f'ERROR: source "{args.source}" not found in sources.yml')
            sys.exit(1)

    all_groups = {}  # merged across all sources for ClickHouse + register script

    # Only wipe generated files for the sources being processed
    deb_out = OUT_DIR / 'debezium'
    deb_out.mkdir(parents=True, exist_ok=True)
    for source in sources:
        prefix = f"connector_{source['name']}_"
        for f in deb_out.glob(f'{prefix}*.json'):
            f.unlink()

    # Wipe dbt models for the sources being processed
    for source in sources:
        src_name = source['name']
        for layer in ('staging', 'marts'):
            layer_dir = DBT_DIR / 'models' / src_name / layer
            if layer_dir.exists():
                for f in layer_dir.glob('*.sql'):
                    f.unlink()

    for source in sources:
        name = source['name']
        print(f"{'─'*60}")
        print(f"Source: {name} ({source['type']}@{source['host']}/{source['database']})")

        try:
            catalog = introspect_source(source)
        except Exception as e:
            print(f"  ERROR connecting to {name}: {e}")
            print(f"  Skipping — check credentials and network access.")
            continue

        total = len(catalog)
        groups = group_by_topic(name, catalog)
        print(f"  Found {total} table(s) → {len(groups)} topic(s):")
        for (_, schema, vol_class), tables in groups.items():
            writes = [catalog[(schema, t)]['writes'] for t in tables]
            print(f"    topic={name}_{schema}_{vol_class:<12}  tables={tables}  writes={writes}")

        print(f"\n  Generating Debezium connectors...")
        gen_debezium(source, catalog)

        print(f"\n  Generating dbt models...")
        gen_dbt(name, catalog)

        all_groups.update(groups)
        # Always write per-source SQL
        gen_clickhouse_source(name, groups)

    print(f"\n{'─'*60}")
    print("Generating ClickHouse SQL (all sources)...")
    gen_clickhouse(all_groups)
    gen_clickhouse_teardown(all_groups)

    print("\nGenerating register script...")
    gen_register_script(all_groups)

    print("\nUpdating dbt_project.yml...")
    gen_dbt_project([s['name'] for s in sources])

    print(f"""
Done.
  generated/debezium/connector_*.json  — one per source+schema+vol_class
  generated/clickhouse/setup.sql       — ClickHouse raw tables + MVs
  generated/clickhouse/teardown.sql    — drops generated objects
  generated/debezium/register.sh       — applies teardown + setup + registers connectors
  dbt/models/staging/stg_*.sql         — updated in-place
  dbt/models/marts/*_history.sql       — updated in-place

To apply:
  bash generated/debezium/register.sh
  cd dbt && dbt run --profiles-dir .

To add a new source (e.g. Oracle):
  1. Add an entry to generator/sources.yml
  2. Re-run:  python3 generator/generate.py
  3. Re-run:  bash generated/debezium/register.sh
  4. Re-run:  cd dbt && dbt run --profiles-dir .
""")

if __name__ == '__main__':
    main()
