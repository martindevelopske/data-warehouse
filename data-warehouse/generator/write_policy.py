#!/usr/bin/env python3
"""
Write a policy edit back to a source DB, for the CDC pipeline demo (Policies tab).
Reads JSON from stdin: {"source": "GIB", "id": "...", "ren_endos_no": "...",
"status": "...", "premium": ..., "effective_date": "YYYY-MM-DD"}. Prints
{"ok": true} or {"ok": false, "error": "..."}.

Only Oracle (GIB) is handled here — the 'insurance' Postgres demo source
writes directly from the Node server via pg.
"""
import json
import sys
from pathlib import Path

import yaml

SOURCES_FILE = Path(__file__).parent / 'sources.yml'

# Native Oracle table/column mapping per source name.
# pol_policy_no alone is NOT unique in GIN_POLICIES — the real primary key is
# (pol_policy_no, pol_ren_endos_no), one row per renewal/endorsement transaction.
WRITE_MAP = {
    'GIB': {
        'table':              'tq_gis.gin_policies',
        'pk_col':              'pol_policy_no',
        'pk2_col':             'pol_ren_endos_no',
        'status_col':          'pol_policy_status',
        'premium_col':         'pol_basic_premium',
        'effective_date_col':  'pol_wef_dt',
    },
}


def main():
    payload = json.loads(sys.stdin.read())
    source_name = payload['source']

    mapping = WRITE_MAP.get(source_name)
    if not mapping:
        print(json.dumps({'ok': False, 'error': f"No write mapping for source '{source_name}'"}))
        return

    sources = yaml.safe_load(open(SOURCES_FILE))['sources']
    source = next((s for s in sources if s['name'] == source_name), None)
    if not source:
        print(json.dumps({'ok': False, 'error': f"Source '{source_name}' not found in sources.yml"}))
        return

    # Accept either a plain date or a full timestamp string; Oracle's TO_DATE
    # needs exactly 'YYYY-MM-DD' for the mask below.
    eff_date = str(payload['effective_date'])[:10]

    where_clause = f"{mapping['pk_col']} = :pk"
    params = {
        'status': payload['status'],
        'premium': payload['premium'],
        'eff_date': eff_date,
        'pk': payload['id'],
    }
    if 'pk2_col' in mapping:
        if not payload.get('ren_endos_no'):
            print(json.dumps({'ok': False, 'error': f"Missing '{mapping['pk2_col']}' — required to uniquely target a row"}))
            return
        where_clause += f" AND {mapping['pk2_col']} = :pk2"
        params['pk2'] = payload['ren_endos_no']

    try:
        import oracledb
        service_name = source.get('extra', {}).get('service_name', source['database'])
        dsn = oracledb.makedsn(source['host'], source.get('port', 1521), service_name=service_name)
        conn = oracledb.connect(user=source['user'], password=source['password'], dsn=dsn)
        cur = conn.cursor()
        cur.execute(
            f"UPDATE {mapping['table']} SET "
            f"{mapping['status_col']} = :status, "
            f"{mapping['premium_col']} = :premium, "
            f"{mapping['effective_date_col']} = TO_DATE(:eff_date, 'YYYY-MM-DD') "
            f"WHERE {where_clause}",
            **params,
        )
        # Safety net: never silently commit a write that touched the wrong number of rows.
        if cur.rowcount != 1:
            conn.rollback()
            conn.close()
            print(json.dumps({'ok': False, 'error': f"Expected to update exactly 1 row, matched {cur.rowcount} — rolled back"}))
            return
        conn.commit()
        conn.close()
        print(json.dumps({'ok': True}))
    except Exception as e:
        print(json.dumps({'ok': False, 'error': str(e)}))


if __name__ == '__main__':
    main()
