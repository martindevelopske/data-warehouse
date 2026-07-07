import psycopg2
from .base import BaseDialect


class PostgresDialect(BaseDialect):

    def connect(self):
        s = self.source
        return psycopg2.connect(
            host=s['host'],
            port=s.get('port', 5432),
            dbname=s['database'],
            user=s['user'],
            password=s['password'],
        )

    def get_tables(self, conn, schemas: list) -> list:
        cur = conn.cursor()
        cur.execute("""
            SELECT table_schema, table_name
            FROM information_schema.tables
            WHERE table_type = 'BASE TABLE'
              AND table_schema = ANY(%s)
            ORDER BY table_schema, table_name
        """, (schemas,))
        return cur.fetchall()

    def get_columns(self, conn, schemas: list) -> dict:
        cur = conn.cursor()
        cur.execute("""
            SELECT table_schema, table_name, column_name, data_type
            FROM information_schema.columns
            WHERE table_schema = ANY(%s)
            ORDER BY table_schema, table_name, ordinal_position
        """, (schemas,))
        result = {}
        for schema, table, col, dtype in cur.fetchall():
            result.setdefault((schema, table), []).append(
                (col, self.normalise_type(dtype))
            )
        return result

    def get_primary_keys(self, conn, schemas: list) -> dict:
        cur = conn.cursor()
        cur.execute("""
            SELECT kcu.table_schema, kcu.table_name, kcu.column_name
            FROM information_schema.table_constraints tc
            JOIN information_schema.key_column_usage kcu
              ON tc.constraint_name = kcu.constraint_name
             AND tc.table_schema    = kcu.table_schema
            WHERE tc.constraint_type = 'PRIMARY KEY'
              AND tc.table_schema = ANY(%s)
            ORDER BY kcu.table_schema, kcu.table_name, kcu.ordinal_position
        """, (schemas,))
        result = {}
        for schema, table, col in cur.fetchall():
            result.setdefault((schema, table), col)
        return result

    def get_write_stats(self, conn, schemas: list) -> dict:
        cur = conn.cursor()
        cur.execute("""
            SELECT schemaname, relname,
                   COALESCE(n_tup_ins,0) + COALESCE(n_tup_upd,0) + COALESCE(n_tup_del,0)
            FROM pg_stat_user_tables
            WHERE schemaname = ANY(%s)
        """, (schemas,))
        return {(r[0], r[1]): r[2] for r in cur.fetchall()}

    def connector_class(self) -> str:
        return 'io.debezium.connector.postgresql.PostgresConnector'

    def base_connector_config(self) -> dict:
        s = self.source
        slot = f"deb_{s['name']}"
        host = s.get('connector_host', s['host'])
        return {
            'database.hostname':         host,
            'database.port':             str(s.get('port', 5432)),
            'database.user':             s['user'],
            'database.password':         s['password'],
            'database.dbname':           s['database'],
            'database.server.name':      s['name'],
            'plugin.name':               'pgoutput',
            'slot.name':                 slot,
            'publication.name':          'debezium_pub',
            'snapshot.mode':             'initial',
            'decimal.handling.mode':     'double',
            'time.precision.mode':       'connect',
        }
