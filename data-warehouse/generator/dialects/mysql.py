"""
MySQL / MariaDB dialect.

Driver: pip install mysql-connector-python
Debezium: io.debezium.connector.mysql.MySqlConnector

Prerequisites on the MySQL server:
  SET GLOBAL binlog_format = 'ROW';
  SET GLOBAL binlog_row_image = 'FULL';
  GRANT SELECT, RELOAD, SHOW DATABASES, REPLICATION SLAVE, REPLICATION CLIENT ON *.* TO 'debezium'@'%';
"""

from .base import BaseDialect


class MySQLDialect(BaseDialect):

    def connect(self):
        try:
            import mysql.connector
        except ImportError:
            raise ImportError("Install mysql-connector-python: pip install mysql-connector-python")
        s = self.source
        return mysql.connector.connect(
            host=s['host'],
            port=s.get('port', 3306),
            database=s['database'],
            user=s['user'],
            password=s['password'],
        )

    def get_tables(self, conn, schemas: list) -> list:
        cur = conn.cursor()
        placeholders = ','.join(['%s'] * len(schemas))
        cur.execute(f"""
            SELECT table_schema, table_name
            FROM information_schema.tables
            WHERE table_type = 'BASE TABLE'
              AND table_schema IN ({placeholders})
            ORDER BY table_schema, table_name
        """, schemas)
        return cur.fetchall()

    def get_columns(self, conn, schemas: list) -> dict:
        cur = conn.cursor()
        placeholders = ','.join(['%s'] * len(schemas))
        cur.execute(f"""
            SELECT table_schema, table_name, column_name, data_type
            FROM information_schema.columns
            WHERE table_schema IN ({placeholders})
            ORDER BY table_schema, table_name, ordinal_position
        """, schemas)
        result = {}
        for schema, table, col, dtype in cur.fetchall():
            result.setdefault((schema, table), []).append(
                (col, self.normalise_type(dtype))
            )
        return result

    def get_primary_keys(self, conn, schemas: list) -> dict:
        cur = conn.cursor()
        placeholders = ','.join(['%s'] * len(schemas))
        cur.execute(f"""
            SELECT table_schema, table_name, column_name
            FROM information_schema.key_column_usage
            WHERE constraint_name = 'PRIMARY'
              AND table_schema IN ({placeholders})
            ORDER BY table_schema, table_name, ordinal_position
        """, schemas)
        result = {}
        for schema, table, col in cur.fetchall():
            result.setdefault((schema, table), col)
        return result

    def get_write_stats(self, conn, schemas: list) -> dict:
        # MySQL doesn't expose cumulative write counts easily without
        # performance_schema. Fall back to row count as a proxy.
        cur = conn.cursor()
        placeholders = ','.join(['%s'] * len(schemas))
        cur.execute(f"""
            SELECT table_schema, table_name, COALESCE(table_rows, 0)
            FROM information_schema.tables
            WHERE table_type = 'BASE TABLE'
              AND table_schema IN ({placeholders})
        """, schemas)
        return {(r[0], r[1]): r[2] for r in cur.fetchall()}

    def connector_class(self) -> str:
        return 'io.debezium.connector.mysql.MySqlConnector'

    def base_connector_config(self) -> dict:
        s = self.source
        server_id = s.get('extra', {}).get('server_id', '184054')
        host = s.get('connector_host', s['host'])
        return {
            'database.hostname':     host,
            'database.port':         str(s.get('port', 3306)),
            'database.user':         s['user'],
            'database.password':     s['password'],
            'database.server.id':    str(server_id),
            'database.server.name':  s['name'],
            'snapshot.mode':         'initial',
            'decimal.handling.mode': 'double',
            'time.precision.mode':   'connect',
            'include.schema.changes': 'false',
        }
