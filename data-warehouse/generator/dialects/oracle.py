"""
Oracle dialect.

Driver: pip install oracledb
Debezium: io.debezium.connector.oracle.OracleConnector

Prerequisites on the Oracle server:
  -- Enable supplemental logging
  ALTER DATABASE ADD SUPPLEMENTAL LOG DATA;
  ALTER DATABASE ADD SUPPLEMENTAL LOG DATA (PRIMARY KEY) COLUMNS;

  -- Create Debezium user (CDB root for multitenant, or direct for non-CDB)
  CREATE USER debezium IDENTIFIED BY debezium;
  GRANT CONNECT, CREATE SESSION TO debezium;
  GRANT SELECT ON V_$DATABASE TO debezium;
  GRANT FLASHBACK ANY TABLE TO debezium;
  GRANT SELECT ANY TABLE TO debezium;
  GRANT SELECT_CATALOG_ROLE TO debezium;
  GRANT EXECUTE_CATALOG_ROLE TO debezium;
  GRANT SELECT ANY TRANSACTION TO debezium;
  GRANT LOGMINING TO debezium;
  GRANT CREATE TABLE TO debezium;
  GRANT LOCK ANY TABLE TO debezium;
  GRANT CREATE SEQUENCE TO debezium;
  GRANT EXECUTE ON DBMS_LOGMNR TO debezium;
  GRANT EXECUTE ON DBMS_LOGMNR_D TO debezium;
  GRANT SELECT ON V_$LOGMNR_LOGS TO debezium;
  GRANT SELECT ON V_$LOGMNR_CONTENTS TO debezium;

Note: Debezium Oracle connector requires the Oracle JDBC driver (ojdbc8.jar)
to be placed in the Kafka Connect plugins directory. The standard Debezium
Docker image does NOT include it due to Oracle licensing restrictions.
See: https://debezium.io/documentation/reference/connectors/oracle.html
"""

from .base import BaseDialect


class OracleDialect(BaseDialect):

    def connect(self):
        try:
            import oracledb
        except ImportError:
            raise ImportError("Install oracledb: pip install oracledb")
        s = self.source
        dsn = oracledb.makedsn(
            s['host'],
            s.get('port', 1521),
            service_name=s.get('extra', {}).get('service_name', s['database']),
        )
        return oracledb.connect(user=s['user'], password=s['password'], dsn=dsn)

    def get_tables(self, conn, schemas: list) -> list:
        cur = conn.cursor()
        schema_list = ','.join(f"'{sc.upper()}'" for sc in schemas)
        cur.execute(f"""
            SELECT owner, table_name
            FROM all_tables
            WHERE owner IN ({schema_list})
            ORDER BY owner, table_name
        """)
        # Oracle returns uppercase; normalise to lowercase to match convention
        return [(r[0].lower(), r[1].lower()) for r in cur.fetchall()]

    def get_columns(self, conn, schemas: list) -> dict:
        cur = conn.cursor()
        schema_list = ','.join(f"'{sc.upper()}'" for sc in schemas)
        cur.execute(f"""
            SELECT owner, table_name, column_name, data_type
            FROM all_tab_columns
            WHERE owner IN ({schema_list})
            ORDER BY owner, table_name, column_id
        """)
        result = {}
        for owner, table, col, dtype in cur.fetchall():
            key = (owner.lower(), table.lower())
            result.setdefault(key, []).append(
                (col.lower(), self.normalise_type(dtype))
            )
        return result

    def get_primary_keys(self, conn, schemas: list) -> dict:
        cur = conn.cursor()
        schema_list = ','.join(f"'{sc.upper()}'" for sc in schemas)
        cur.execute(f"""
            SELECT acc.owner, acc.table_name, acc.column_name
            FROM all_cons_columns acc
            JOIN all_constraints ac
              ON acc.constraint_name = ac.constraint_name
             AND acc.owner           = ac.owner
            WHERE ac.constraint_type = 'P'
              AND acc.owner IN ({schema_list})
            ORDER BY acc.owner, acc.table_name, acc.position
        """)
        result = {}
        for owner, table, col in cur.fetchall():
            key = (owner.lower(), table.lower())
            result.setdefault(key, col.lower())
        return result

    def get_write_stats(self, conn, schemas: list) -> dict:
        # DBA_TAB_MODIFICATIONS tracks inserts+updates+deletes since last DBMS_STATS
        # Falls back to row count if the user lacks DBA privileges.
        cur = conn.cursor()
        schema_list = ','.join(f"'{sc.upper()}'" for sc in schemas)
        try:
            cur.execute(f"""
                SELECT table_owner, table_name,
                       COALESCE(inserts,0) + COALESCE(updates,0) + COALESCE(deletes,0)
                FROM dba_tab_modifications
                WHERE table_owner IN ({schema_list})
            """)
            return {(r[0].lower(), r[1].lower()): r[2] for r in cur.fetchall()}
        except Exception:
            # Fall back to row count
            cur.execute(f"""
                SELECT owner, table_name, COALESCE(num_rows, 0)
                FROM all_tables
                WHERE owner IN ({schema_list})
            """)
            return {(r[0].lower(), r[1].lower()): r[2] for r in cur.fetchall()}

    def connector_class(self) -> str:
        return 'io.debezium.connector.oracle.OracleConnector'

    def base_connector_config(self) -> dict:
        s = self.source
        extra = s.get('extra', {})
        host = s.get('connector_host', s['host'])
        safe = s['name']
        schemas = s.get('schemas', [])
        cfg = {
            'database.hostname':        host,
            'database.port':            str(s.get('port', 1521)),
            'database.user':            s['user'],
            'database.password':        s['password'],
            'database.dbname':          s['database'],
            'database.server.name':     safe,
            # Debezium's initial snapshot always walks schema/DDL for every table
            # in the database instance, regardless of schema.include.list — that
            # setting only filters which tables get row-data + change events, not
            # which get scanned for schema history (LogMiner needs full-DB schema
            # context to parse the shared redo log). 'schema_only' skips the
            # redundant full row-data re-snapshot on top of that unavoidable walk —
            # appropriate here since generator/bulk_load.py already loaded historical
            # row data directly. Use 'initial' only for a source with no prior bulk load.
            'snapshot.mode':            extra.get('snapshot_mode', 'schema_only'),
            'decimal.handling.mode':    'double',
            'time.precision.mode':      'connect',
            'log.mining.strategy':      extra.get('log_mining_strategy', 'online_catalog'),
            # Filters which tables get captured/streamed (not what gets schema-scanned — see above).
            'schema.include.list':      ','.join(sc.upper() for sc in schemas),
            # Large fetch size reduces JDBC round-trips when reading table rows
            'snapshot.fetch.size':      str(int(extra.get('snapshot_fetch_size', 50000))),
            # Oracle connector requires a Kafka-backed schema history store
            'schema.history.internal.kafka.bootstrap.servers': 'kafka:9092',
            'schema.history.internal.kafka.topic':             f'schema-history.{safe}',
            # Without this, the schema-history walk above captures DDL for every table
            # in the database instance (all schemas), not just table.include.list —
            # this is what makes the walk so slow on a large multi-module instance.
            # Trade-off: adding a table to capture later that wasn't in the original
            # list requires a manual reset (stop connector, delete schema-history
            # topic, snapshot.mode=recovery, add table, restart) instead of a live edit.
            'schema.history.internal.store.only.captured.tables.ddl': 'true',
        }
        # Multitenant (CDB/PDB) setup
        if 'pdb_name' in extra:
            cfg['database.pdb.name'] = extra['pdb_name']
        return cfg
