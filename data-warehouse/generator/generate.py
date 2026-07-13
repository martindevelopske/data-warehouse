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

def json_extractor(json_key: str, normalised_type: str, alt_key: str = None) -> str:
    """json_key must match the JSON payload's actual key casing. alt_key is an
    optional fallback casing to check if json_key isn't present in a given row —
    needed because different ingestion paths for the same raw table can write
    differently-cased keys for the same column (e.g. our own bulk_load.py always
    lowercases column names, while Debezium's Oracle CDC preserves the DB's
    native uppercase identifiers) — ClickHouse's JSONExtract* is an exact,
    case-sensitive key match, so a single casing can silently miss half the rows."""
    src = "if(op = 'd', before_data, after_data)"
    fn_map = {
        'integer':          'JSONExtractInt',
        'bigint':           'JSONExtractInt',
        'smallint':         'JSONExtractInt',
        'numeric':          'JSONExtractFloat',
        'real':             'JSONExtractFloat',
        'double precision': 'JSONExtractFloat',
        'boolean':          'JSONExtractUInt',
    }
    fn = fn_map.get(normalised_type, 'JSONExtractString')
    if alt_key and alt_key != json_key:
        return f"if(JSONHas({src}, '{json_key}'), {fn}({src}, '{json_key}'), {fn}({src}, '{alt_key}'))"
    return f"{fn}({src}, '{json_key}')"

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

        # Override schema history topic to be per-connector (Oracle-specific, ignored by
        # other DBs). Debezium requires a dedicated schema history topic per connector —
        # sharing one across multiple connectors (e.g. our high/medium/low/reference
        # buckets for the same source) is unsupported and can corrupt the history.
        if 'schema.history.internal.kafka.topic' in base:
            base['schema.history.internal.kafka.topic'] = f'schema-history.{safe}'

        config = {
            "name": f"connector_{safe}",
            "config": {
                "connector.class": dialect.connector_class(),
                **base,
                "topic.prefix": prefix,
                "table.include.list": ','.join(
                    f"{schema}.{t}" for t in tables
                ),
                # Route all per-table topics → one topic per source+schema+vol_class.
                # (?i) case-insensitive: some DBs (e.g. Oracle) put the schema in the
                # topic name in its native uppercase form regardless of how we wrote
                # it in sources.yml/schemas.yml, so a case-sensitive match here would
                # silently never fire and every record would fall through unrouted.
                "transforms": "router,unwrap",
                "transforms.router.type": "io.debezium.transforms.ByLogicalTableRouter",
                "transforms.router.topic.regex": f"(?i){prefix}\\.{schema}\\..+",
                "transforms.router.topic.replacement": topic,
                # Flatten envelope; embed __op, __ts_ms, __before, __table
                "transforms.unwrap.type": "io.debezium.transforms.ExtractNewRecordState",
                "transforms.unwrap.add.fields": "op,ts_ms,before,table",
                "transforms.unwrap.drop.tombstones": "false",
                "key.converter": "org.apache.kafka.connect.json.JsonConverter",
                "key.converter.schemas.enable": "false",
                "value.converter": "org.apache.kafka.connect.json.JsonConverter",
                "value.converter.schemas.enable": "false",
                # Buckets that multiplex many tables' schemas through one connector task
                # (chiefly `reference`, which can carry thousands) hit a known Debezium/
                # Kafka Connect bug where ExtractNewRecordState's internal schema cache for
                # add.fields gets confused across that many distinct table schemas, throwing
                # "Struct schemas do not match" and killing the WHOLE task — taking every
                # other table in the bucket down with it, not just the offending record.
                # errors.tolerance=all makes the framework skip and log just the one bad
                # record instead, so streaming for the other thousands of tables continues.
                "errors.tolerance": "all",
                "errors.log.enable": "true",
                "errors.log.include.messages": "true",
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

def gen_dbt(source_name: str, catalog: dict, source_type: str = '', tenant_id: str = None) -> None:
    stg_dir  = DBT_DIR / 'models' / source_name / 'staging'
    mart_dir = DBT_DIR / 'models' / source_name / 'marts'
    stg_dir.mkdir(parents=True, exist_ok=True)
    mart_dir.mkdir(parents=True, exist_ok=True)

    # Oracle rows can come from two different ingestion paths that write two
    # different JSON key casings for the same column: Debezium's live CDC
    # preserves Oracle's native uppercase identifiers, while our own
    # bulk_load.py always lowercases column names. Try uppercase first (the
    # ongoing/steady-state CDC path), falling back to lowercase (historical
    # bulk-loaded rows) per-row via json_extractor's alt_key.
    def json_key_for(col: str) -> str:
        return col.upper() if source_type == 'oracle' else col

    def json_alt_key_for(col: str):
        return col if source_type == 'oracle' else None

    for (schema, table), meta in sorted(catalog.items()):
        vol_class  = meta['vol_class']
        raw_tbl    = f"raw.{source_name}_{schema}_{vol_class}"
        columns    = meta['columns']
        pk         = meta['pk']
        base_name  = safe_name(table)   # spaces → underscores for filenames / ref()
        # dbt's ref() registry is flat by file basename project-wide, regardless of
        # which directory a model lives in (this is exactly what caused the CRM/COP
        # duplicate-model bug earlier). A tenant-tagged source's model name must
        # therefore be globally unique — every tenant sharing an entity would
        # otherwise produce identically-named models (e.g. every tenant's
        # "gin_policies_history") and collide the moment a second tenant exists.
        # Sources without a tenant_id (today's static sources) are unaffected.
        model_name = f"{safe_name(source_name)}__{base_name}" if tenant_id else base_name

        # ── Staging model ─────────────────────────────────────────────────
        col_lines = []
        for col, dtype in columns:
            expr = json_extractor(json_key_for(col), dtype, json_alt_key_for(col))
            col_lines.append(f"  {expr:<68} AS {quote_col(col)}")

        tenant_col_line = f"  '{tenant_id}'" + " " * 61 + "AS tenant_id,\n" if tenant_id else ""

        stg_sql = (
            f"-- source: {source_name}.{schema}.{table}  topic: {source_name}_{schema}_{vol_class}\n"
            "SELECT DISTINCT\n"
            + ',\n'.join(col_lines)
            + ",\n" + tenant_col_line
            + "  op = 'd'                                                               AS is_deleted,\n"
            + "  op,\n"
            + "  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at\n"
            + f"FROM {raw_tbl}\n"
            # lower(): Oracle's __table field reflects the DB's native uppercase
            # identifier casing, not our lowercase-normalized table name — a plain
            # equality here would silently match zero rows for any Oracle source.
            + f"WHERE lower(source_table) = '{table.lower()}'\n"
            + "  AND op IN ('c', 'u', 'd', 'r')\n"
            + "  AND (after_data != '' OR before_data != '')\n"
        )
        (stg_dir / f"stg_{model_name}.sql").write_text(stg_sql)

        # ── Mart model ────────────────────────────────────────────────────
        other_cols  = [c for c, _ in columns if c != pk]
        # tenant_id is a plain passthrough column here, not part of the SCD2
        # PARTITION BY below — each tenant's own marts table only ever holds
        # that tenant's rows anyway, so partitioning by pk alone stays correct.
        all_cols    = [pk] + other_cols + (['tenant_id'] if tenant_id else [])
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

# ── Generate: consolidated cross-tenant dbt models ───────────────────────────

def gen_consolidated_dbt(entity: str, tenant_source_names: list, table_names: list) -> None:
    """
    Additive, cross-tenant view: one model per logical table, UNIONing every
    tenant's own marts history table for that entity. Every branch already
    carries its own tenant_id literal column (from gen_dbt's tenant_id
    handling), so no extra transform is needed here — this never touches any
    per-tenant SCD2 logic, it just reads already-built marts tables.
    """
    mart_dir = DBT_DIR / 'models' / f'{entity}_consolidated' / 'marts'
    mart_dir.mkdir(parents=True, exist_ok=True)

    # Wipe stale consolidated models from a previous run — the tenant list or
    # table set for this entity may have shrunk since the last generate.
    for f in mart_dir.glob('*.sql'):
        f.unlink()

    for table in sorted(table_names):
        base_name = safe_name(table)
        # Prefixed by entity, same reasoning as gen_dbt's tenant_id model naming:
        # dbt's ref() registry is flat by file basename project-wide, so an
        # unprefixed "policies_history" here would collide with any other
        # source's own model of the same table name (confirmed: it collided
        # with the static `insurance` source's own policies_history.sql).
        model_name = f"{safe_name(entity)}_consolidated__{base_name}"
        branches = '\nUNION ALL\n'.join(
            f"SELECT * FROM {{{{ ref('{safe_name(sn)}__{base_name}_history') }}}}"
            for sn in sorted(tenant_source_names)
        )
        sql = (
            f"-- consolidated across every {entity} tenant\n"
            + branches + "\n"
        )
        (mart_dir / f"{model_name}_history.sql").write_text(sql)

    print(f"  [dbt] {entity}_consolidated: {len(table_names)} model(s) across {len(tenant_source_names)} tenant(s)")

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

def save_sources(path: Path, sources_list: list) -> None:
    """Add-or-update sources.yml's `sources` list while preserving every other
    top-level key (e.g. `tenant_registry:`) — mirrors pipeline-ui's writeSources()."""
    with open(path) as f:
        doc = yaml.safe_load(f) or {}
    doc['sources'] = sources_list
    with open(path, 'w') as f:
        yaml.dump(doc, f, sort_keys=False)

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
    parser.add_argument('--tenant-group', default='', metavar='ENTITY',
                         help="Resolve every active tenant for this entity (e.g. GENERAL_INSURANCE) via "
                              "tenant_registry.py, add-or-update them into sources.yml, and process just those. "
                              "Requires --schemas.")
    parser.add_argument('--list-tenants', default='', metavar='ENTITY',
                         help='Print the tenant ids currently resolved for this entity as JSON and exit — no '
                              'side effects. Used by the tenant-lifecycle watcher to cheaply detect changes '
                              'without paying for a full generate. Requires --schemas.')
    parser.add_argument('--schemas', default='',
                         help='Comma-separated schema list to capture, required with --tenant-group/--list-tenants '
                              '(e.g. TQ_GIS) — the registry has no notion of which schemas within a tenant\'s '
                              'database this pipeline should capture, only the connection details.')
    args = parser.parse_args()

    sources_file = Path(args.sources_file)

    if args.list_tenants:
        import tenant_registry
        schemas = [s.strip() for s in args.schemas.split(',') if s.strip()]
        try:
            resolved = tenant_registry.resolve_tenant_sources(args.list_tenants, schemas)
        except RuntimeError as e:
            print(f'ERROR: {e}', file=sys.stderr)
            sys.exit(1)
        print(json.dumps([s['tenant_id'] for s in resolved]))
        return

    all_sources = load_sources(sources_file)
    sources = all_sources
    print(f"Loaded {len(sources)} source(s) from {sources_file}\n")

    if args.tenant_group:
        import tenant_registry
        schemas = [s.strip() for s in args.schemas.split(',') if s.strip()]
        try:
            resolved = tenant_registry.resolve_tenant_sources(args.tenant_group, schemas)
        except RuntimeError as e:
            print(f'ERROR: {e}')
            sys.exit(1)
        print(f"Resolved {len(resolved)} tenant(s) for entity '{args.tenant_group}'\n")
        # Add-or-update by name; never remove an entry this run didn't see — a
        # transient registry hiccup shouldn't delete a tenant's configuration.
        by_name = {s['name']: s for s in all_sources}
        for s in resolved:
            by_name[s['name']] = s
        all_sources = list(by_name.values())
        save_sources(sources_file, all_sources)
        sources = resolved
    elif args.source:
        sources = [s for s in sources if s['name'] == args.source]
        if not sources:
            print(f'ERROR: source "{args.source}" not found in sources.yml')
            sys.exit(1)

    all_groups = {}  # merged across all sources for ClickHouse + register script
    entity_table_names = set()  # union of table names seen, for --tenant-group's consolidated view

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
        gen_dbt(name, catalog, source['type'], source.get('tenant_id'))

        all_groups.update(groups)
        entity_table_names.update(table for (_, table) in catalog.keys())
        # Always write per-source SQL
        gen_clickhouse_source(name, groups)

    if args.tenant_group and sources:
        print(f"\n{'─'*60}")
        print(f"Generating consolidated cross-tenant dbt models for '{args.tenant_group}'...")
        gen_consolidated_dbt(args.tenant_group, [s['name'] for s in sources], sorted(entity_table_names))

    print(f"\n{'─'*60}")
    print("Generating ClickHouse SQL (all sources)...")
    gen_clickhouse(all_groups)
    gen_clickhouse_teardown(all_groups)

    print("\nGenerating register script...")
    gen_register_script(all_groups)

    print("\nUpdating dbt_project.yml...")
    dbt_project_names = [s['name'] for s in all_sources]
    # gen_dbt_project overwrites the file from exactly the list it's given, so
    # every previously-onboarded entity's consolidated group must be included
    # here too, not just the one (if any) this run touched — discovered by
    # scanning for existing dbt/models/*_consolidated directories rather than
    # tracked in separate state, so it self-heals regardless of run history.
    consolidated_dir = DBT_DIR / 'models'
    existing_consolidated = {d.name for d in consolidated_dir.glob('*_consolidated') if d.is_dir()} \
        if consolidated_dir.exists() else set()
    if args.tenant_group and sources:
        existing_consolidated.add(f'{args.tenant_group}_consolidated')
    dbt_project_names.extend(sorted(existing_consolidated))
    gen_dbt_project(dbt_project_names)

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
