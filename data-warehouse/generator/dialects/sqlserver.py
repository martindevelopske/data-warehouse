"""
SQL Server dialect.

Driver: pip install pyodbc  (requires Microsoft ODBC Driver 17+ installed on the host)
Debezium: io.debezium.connector.sqlserver.SqlServerConnector

Prerequisites on SQL Server:
  -- Enable CDC on the database
  USE your_database;
  EXEC sys.sp_cdc_enable_db;

  -- Enable CDC on each table
  EXEC sys.sp_cdc_enable_table
    @source_schema = N'dbo',
    @source_name   = N'your_table',
    @role_name     = NULL;

  -- Create Debezium user
  CREATE LOGIN debezium WITH PASSWORD = 'debezium!';
  CREATE USER  debezium FOR LOGIN debezium;
  GRANT SELECT ON SCHEMA::dbo TO debezium;
  EXEC sp_addrolemember N'db_datareader', N'debezium';
"""

from .base import BaseDialect


class SQLServerDialect(BaseDialect):

    def connect(self):
        try:
            import pyodbc
        except ImportError:
            raise ImportError("Install pyodbc: pip install pyodbc")
        s = self.source
        driver = s.get('extra', {}).get('driver', 'ODBC Driver 17 for SQL Server')
        conn_str = (
            f"DRIVER={{{driver}}};"
            f"SERVER={s['host']},{s.get('port', 1433)};"
            f"DATABASE={s['database']};"
            f"UID={s['user']};PWD={s['password']};"
            "TrustServerCertificate=yes;"
        )
        import pyodbc
        return pyodbc.connect(conn_str)

    def get_tables(self, conn, schemas: list) -> list:
        cur = conn.cursor()
        placeholders = ','.join(['?'] * len(schemas))
        cur.execute(f"""
            SELECT table_schema, table_name
            FROM information_schema.tables
            WHERE table_type = 'BASE TABLE'
              AND table_schema IN ({placeholders})
            ORDER BY table_schema, table_name
        """, schemas)
        return [(r[0], r[1]) for r in cur.fetchall()]

    def get_columns(self, conn, schemas: list) -> dict:
        cur = conn.cursor()
        placeholders = ','.join(['?'] * len(schemas))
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
        placeholders = ','.join(['?'] * len(schemas))
        cur.execute(f"""
            SELECT kcu.table_schema, kcu.table_name, kcu.column_name
            FROM information_schema.table_constraints tc
            JOIN information_schema.key_column_usage kcu
              ON tc.constraint_name = kcu.constraint_name
             AND tc.table_schema    = kcu.table_schema
            WHERE tc.constraint_type = 'PRIMARY KEY'
              AND tc.table_schema IN ({placeholders})
            ORDER BY kcu.table_schema, kcu.table_name, kcu.ordinal_position
        """, schemas)
        result = {}
        for schema, table, col in cur.fetchall():
            result.setdefault((schema, table), col)
        return result

    def get_write_stats(self, conn, schemas: list) -> dict:
        # Use index usage stats as a write proxy
        cur = conn.cursor()
        try:
            cur.execute("""
                SELECT
                  OBJECT_SCHEMA_NAME(i.object_id) AS schema_name,
                  OBJECT_NAME(i.object_id)        AS table_name,
                  SUM(s.user_updates)             AS writes
                FROM sys.indexes i
                JOIN sys.dm_db_index_usage_stats s
                  ON i.object_id = s.object_id
                 AND i.index_id  = s.index_id
                WHERE OBJECT_SCHEMA_NAME(i.object_id) IS NOT NULL
                GROUP BY i.object_id
            """)
            return {(r[0], r[1]): (r[2] or 0) for r in cur.fetchall()}
        except Exception:
            # Fall back to row count from sys.partitions
            cur.execute("""
                SELECT
                  OBJECT_SCHEMA_NAME(p.object_id),
                  OBJECT_NAME(p.object_id),
                  SUM(p.rows)
                FROM sys.partitions p
                WHERE p.index_id IN (0, 1)
                  AND OBJECT_SCHEMA_NAME(p.object_id) IS NOT NULL
                GROUP BY p.object_id
            """)
            return {(r[0], r[1]): (r[2] or 0) for r in cur.fetchall()}

    def connector_class(self) -> str:
        return 'io.debezium.connector.sqlserver.SqlServerConnector'

    def base_connector_config(self) -> dict:
        s = self.source
        host = s.get('connector_host', s['host'])
        return {
            'database.hostname':     host,
            'database.port':         str(s.get('port', 1433)),
            'database.user':         s['user'],
            'database.password':     s['password'],
            'database.names':        s['database'],
            'database.server.name':  s['name'],
            'snapshot.mode':         'initial',
            'decimal.handling.mode': 'double',
            'time.precision.mode':   'connect',
            'database.encrypt':      'false',
        }
