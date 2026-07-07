#!/usr/bin/env python3
"""
Introspect a single source and print JSON to stdout.
Usage: python3 inspect.py <source_name>
"""
import json, sys
from collections import defaultdict
from pathlib import Path

import yaml

sys.path.insert(0, str(Path(__file__).parent))
from dialects.registry import get_dialect

VOLUME_THRESHOLDS = {'high': 10_000, 'medium': 1_000, 'low': 100}

def classify(writes: int) -> str:
    for cls, threshold in VOLUME_THRESHOLDS.items():
        if writes >= threshold:
            return cls
    return 'reference'

def main():
    if len(sys.argv) < 2:
        print(json.dumps({'error': 'Usage: inspect.py <source_name>'}))
        sys.exit(1)

    name = sys.argv[1]
    sources_file = Path(__file__).parent / 'sources.yml'
    sources = yaml.safe_load(open(sources_file))['sources']
    source = next((s for s in sources if s['name'] == name), None)

    if not source:
        print(json.dumps({'error': f"Source '{name}' not found"}))
        sys.exit(1)

    dialect = get_dialect(source)
    schemas = source.get('schemas', [])

    try:
        conn = dialect.connect()
    except Exception as e:
        print(json.dumps({'error': f"Connection failed: {e}"}))
        sys.exit(1)

    # Do a cheap count first to decide whether to fetch columns
    tables = dialect.get_tables(conn, schemas)
    total_tables = len(tables)
    include_columns = total_tables <= 100

    stats  = dialect.get_write_stats(conn, schemas)
    if include_columns:
        cols_map = dialect.get_columns(conn, schemas)
        pk_map   = dialect.get_primary_keys(conn, schemas)
    else:
        cols_map, pk_map = {}, {}
    conn.close()

    schema_tables = defaultdict(list)
    for schema, table in tables:
        cols   = cols_map.get((schema, table), [])
        pk     = pk_map.get((schema, table), cols[0][0] if cols else None)
        writes = stats.get((schema, table), 0)
        schema_tables[schema].append({
            'name':      table,
            'pk':        pk,
            'col_count': len(cols),
            'columns':   [{'name': c, 'type': t} for c, t in cols],
            'writes':    writes,
            'vol_class': classify(writes),
        })

    result = [
        {
            'schema': schema,
            'table_count': len(tbls),
            'lazy_columns': not include_columns,
            'tables': sorted(tbls, key=lambda t: -t['writes']),
        }
        for schema, tbls in sorted(schema_tables.items())
    ]

    print(json.dumps(result))

if __name__ == '__main__':
    main()
