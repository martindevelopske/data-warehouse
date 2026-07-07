#!/usr/bin/env python3
"""
Fetch columns for a single table.
Usage: python3 columns.py <source_name> <schema> <table>
"""
import json, sys
from pathlib import Path
import yaml

sys.path.insert(0, str(Path(__file__).parent))
from dialects.registry import get_dialect

def main():
    if len(sys.argv) < 4:
        print(json.dumps({'error': 'Usage: columns.py <source> <schema> <table>'}))
        sys.exit(1)

    source_name, schema, table = sys.argv[1], sys.argv[2], sys.argv[3]
    sources_file = Path(__file__).parent / 'sources.yml'
    sources = yaml.safe_load(open(sources_file))['sources']
    source = next((s for s in sources if s['name'] == source_name), None)

    if not source:
        print(json.dumps({'error': f"Source '{source_name}' not found"}))
        sys.exit(1)

    dialect = get_dialect(source)
    try:
        conn = dialect.connect()
    except Exception as e:
        print(json.dumps({'error': f"Connection failed: {e}"}))
        sys.exit(1)

    cols_map = dialect.get_columns(conn, [schema])
    pk_map   = dialect.get_primary_keys(conn, [schema])
    conn.close()

    cols = cols_map.get((schema.lower(), table.lower()), [])
    pk   = pk_map.get((schema.lower(), table.lower()))
    print(json.dumps({
        'columns': [{'name': c, 'type': t} for c, t in cols],
        'pk': pk,
    }))

if __name__ == '__main__':
    main()
