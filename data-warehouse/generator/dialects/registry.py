from .postgres  import PostgresDialect
from .mysql     import MySQLDialect
from .oracle    import OracleDialect
from .sqlserver import SQLServerDialect

DIALECTS = {
    'postgres':  PostgresDialect,
    'postgresql':PostgresDialect,
    'mysql':     MySQLDialect,
    'mariadb':   MySQLDialect,
    'oracle':    OracleDialect,
    'sqlserver': SQLServerDialect,
    'mssql':     SQLServerDialect,
}

def get_dialect(source: dict):
    db_type = source['type'].lower()
    cls = DIALECTS.get(db_type)
    if cls is None:
        raise ValueError(
            f"Unknown db type '{db_type}'. "
            f"Supported: {', '.join(DIALECTS)}"
        )
    return cls(source)
