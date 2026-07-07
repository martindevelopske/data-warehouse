"""
Base dialect — all source DB dialects extend this.

Each dialect is responsible for:
  1. Connecting to the source DB
  2. Introspecting tables, columns, primary keys, write volume
  3. Returning the correct Debezium connector class and DB-specific config
"""

from abc import ABC, abstractmethod


class BaseDialect(ABC):

    def __init__(self, source: dict):
        """
        source: one entry from sources.yml
        {
          name, type, host, port, database, user, password,
          schemas: [list of schemas to include],
          extra: {any db-specific keys}
        }
        """
        self.source = source

    # ── Connection ────────────────────────────────────────────────────────────

    @abstractmethod
    def connect(self):
        """Return a live DB connection."""

    # ── Introspection ─────────────────────────────────────────────────────────

    @abstractmethod
    def get_tables(self, conn, schemas: list) -> list:
        """Return [(schema, table), ...]"""

    @abstractmethod
    def get_columns(self, conn, schemas: list) -> dict:
        """Return {(schema, table): [(col_name, pg_normalised_type), ...]}"""

    @abstractmethod
    def get_primary_keys(self, conn, schemas: list) -> dict:
        """Return {(schema, table): first_pk_column_name}"""

    @abstractmethod
    def get_write_stats(self, conn, schemas: list) -> dict:
        """
        Return {(schema, table): cumulative_write_count}.
        If the DB doesn't expose write stats, return row counts as a proxy.
        """

    # ── Debezium connector config ─────────────────────────────────────────────

    @abstractmethod
    def connector_class(self) -> str:
        """e.g. 'io.debezium.connector.postgresql.PostgresConnector'"""

    @abstractmethod
    def base_connector_config(self) -> dict:
        """
        DB-specific Debezium config fields that go into every connector
        generated for this source (hostname, port, credentials, plus any
        DB-specific options like slot.name for PG, server.id for MySQL, etc.)
        """

    # ── Type normalisation ────────────────────────────────────────────────────

    def normalise_type(self, native_type: str) -> str:
        """
        Map a native DB column type to a normalised type name that the
        json_extractor() function in the generator understands.
        Default covers standard SQL types; override for DB-specific quirks.
        """
        t = native_type.lower().split('(')[0].strip()
        mapping = {
            # integers
            'int':       'integer',
            'int4':      'integer',
            'integer':   'integer',
            'int8':      'bigint',
            'bigint':    'bigint',
            'int2':      'smallint',
            'smallint':  'smallint',
            'tinyint':   'smallint',
            'mediumint': 'integer',
            # decimals
            'numeric':   'numeric',
            'decimal':   'numeric',
            'number':    'numeric',   # Oracle
            'float':     'double precision',
            'float4':    'real',
            'float8':    'double precision',
            'real':      'real',
            'double':    'double precision',
            'double precision': 'double precision',
            # boolean
            'bool':      'boolean',
            'boolean':   'boolean',
            'bit':       'boolean',   # MySQL
            # text
            'text':      'text',
            'varchar':   'character varying',
            'varchar2':  'character varying',   # Oracle
            'nvarchar':  'character varying',
            'nvarchar2': 'character varying',   # Oracle
            'char':      'character',
            'nchar':     'character',
            'clob':      'text',       # Oracle
            'nclob':     'text',       # Oracle
            'longtext':  'text',       # MySQL
            'mediumtext':'text',       # MySQL
            'tinytext':  'text',       # MySQL
            # uuid
            'uuid':      'uuid',
            'uniqueidentifier': 'uuid',   # SQL Server
            # dates / times
            'date':      'date',
            'datetime':  'timestamp without time zone',
            'datetime2': 'timestamp without time zone',   # SQL Server
            'timestamp': 'timestamp without time zone',
            'timestamptz': 'timestamp with time zone',
            # json
            'json':      'json',
            'jsonb':     'jsonb',
        }
        return mapping.get(t, 'text')
