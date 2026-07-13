#!/usr/bin/env python3
"""
Client for tenant-registry-service — resolves which tenants exist for a given
service-database entity (e.g. GENERAL_INSURANCE, CRM) and their real connection
details, for the automatic tenant-discovery path of the CDC pipeline.

One tenant = one customer. Every (tenant, entity) pair is a fully separate,
physically distinct database — never shared with another tenant, and never
shared across entities within one tenant either.

Registry connection config lives in sources.yml's top-level `tenant_registry:`
block:

  tenant_registry:
    base_url: https://tenant-registry.internal.example.com/api/v1
    api_key: ...
    api_key_header: X-API-Key    # optional, defaults to X-API-Key
    oracle_cdb_overrides:        # optional, see _oracle_cdb_override() below
      <oracle-host>: <cdb-root-database-name>

Known limitation: the registry's per-tenant DB config is PDB-only for Oracle —
it only ever carries what a normal application needs to connect directly to
its own service/PDB (confirmed by reading tenant-registry-service's own tests:
Oracle jdbc URLs are built as either `@//host:port/serviceName` or the legacy
`@host:port:SID` form — there is no CDB-root field anywhere). Debezium's
LogMiner, uniquely, needs the CDB root's own `database.dbname` too, since
that's an infra-level fact about which physical Oracle instance hosts a
tenant's PDB — not something any tenant-facing API would ever need to expose.
That mapping is therefore a small manual override, keyed by host, layered on
top of whatever the registry returns (see `_oracle_cdb_override`).
"""
import json
import re
import sys
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

import yaml

SOURCES_FILE = Path(__file__).parent / 'sources.yml'

DB_TYPE_TO_SOURCE_TYPE = {
    'ORACLE': 'oracle',
    'POSTGRESQL': 'postgres',
    'MYSQL': 'mysql',
    'MARIADB': 'mysql',
    'SQLSERVER': 'sqlserver',
}


def _load_registry_config() -> dict:
    doc = yaml.safe_load(open(SOURCES_FILE)) or {}
    cfg = doc.get('tenant_registry') or {}
    if not cfg.get('base_url'):
        raise RuntimeError("sources.yml is missing a 'tenant_registry.base_url' entry")
    return cfg


def _registry_request(path: str) -> object:
    cfg = _load_registry_config()
    url = cfg['base_url'].rstrip('/') + path
    headers = {}
    if cfg.get('api_key'):
        headers[cfg.get('api_key_header', 'X-API-Key')] = cfg['api_key']
    req = urllib.request.Request(url, headers=headers)
    try:
        with urllib.request.urlopen(req, timeout=15) as resp:
            return json.loads(resp.read())
    except urllib.error.HTTPError as e:
        raise RuntimeError(f'Registry request failed ({e.code}) for {url}: {e.read().decode(errors="replace")}')
    except urllib.error.URLError as e:
        raise RuntimeError(f'Registry unreachable at {url}: {e.reason}')


def list_active_tenants() -> list:
    """GET /tenants/active -> every ACTIVE tenant (any entity)."""
    return _registry_request('/tenants/active')


def get_database_config(tenant_id: str) -> dict:
    """GET /tenants/{tenantId}/database-config -> {'databases': [ServiceDatabaseConfigDTO, ...]}"""
    return _registry_request(f'/tenants/{urllib.parse.quote(tenant_id)}/database-config')


def _slugify(value: str) -> str:
    return re.sub(r'[^a-zA-Z0-9_]', '_', value).strip('_')


def _oracle_cdb_override(host: str):
    """Returns the CDB root's database.dbname for `host`, or None if this host
    isn't a multitenant (CDB/PDB) Oracle instance per sources.yml's
    tenant_registry.oracle_cdb_overrides map."""
    cfg = _load_registry_config()
    return (cfg.get('oracle_cdb_overrides') or {}).get(host)


def _build_source(entity: str, tenant_id: str, tenant_name: str, entry: dict, schemas: list) -> dict:
    db_type = (entry.get('databaseType') or '').upper()
    source_type = DB_TYPE_TO_SOURCE_TYPE.get(db_type)
    if source_type is None:
        raise ValueError(f"Unsupported databaseType '{db_type}' for tenant {tenant_id}")

    source = {
        'name': f'{entity}__{_slugify(tenant_id)}',
        'type': source_type,
        'host': entry['host'],
        'connector_host': entry['host'],
        'port': entry['port'],
        'user': entry['username'],
        'password': entry['password'],
        'schemas': schemas,
        'tenant_id': tenant_id,
        'tenant_name': tenant_name,
    }

    if source_type == 'oracle':
        service_name = entry.get('serviceName') or entry.get('databaseName')
        cdb_root = _oracle_cdb_override(entry['host'])
        if cdb_root:
            # Multitenant Oracle: CDB root for Debezium's LogMiner, PDB service
            # name for our own scripts' direct connections — matches the split
            # oracle.py's connect()/base_connector_config() already expect.
            source['database'] = cdb_root
            source['extra'] = {
                'pdb_name': entry.get('databaseName') or service_name,
                'service_name': service_name,
            }
        else:
            # No override for this host: treat as a plain (non-CDB) Oracle instance.
            source['database'] = service_name
            source['extra'] = {'service_name': service_name}
    else:
        source['database'] = entry.get('databaseName') or entry.get('serviceName')

    return source


def resolve_tenant_sources(entity: str, schemas: list) -> list:
    """
    For every ACTIVE tenant that has a database-config entry named `entity`
    (e.g. GENERAL_INSURANCE / CRM / FINANCE / LIFE_INSURANCE), build a
    sources.yml-shaped source dict for it. Tenants without this entity, or
    whose database-config lookup fails, are skipped with a warning — not a
    hard error, since one tenant's registry hiccup shouldn't block the rest.
    """
    sources = []
    for tenant in list_active_tenants():
        tenant_id = tenant['tenantId']
        tenant_name = tenant.get('name', tenant_id)
        try:
            db_config = get_database_config(tenant_id)
        except RuntimeError as e:
            print(f'  warning: skipping tenant {tenant_id} ({tenant_name}): {e}', file=sys.stderr)
            continue
        entry = next((d for d in db_config.get('databases', []) if d.get('name') == entity), None)
        if entry is None:
            continue
        try:
            sources.append(_build_source(entity, tenant_id, tenant_name, entry, schemas))
        except ValueError as e:
            print(f'  warning: skipping tenant {tenant_id} ({tenant_name}): {e}', file=sys.stderr)
    return sources


if __name__ == '__main__':
    if len(sys.argv) < 2:
        print('Usage: tenant_registry.py <entity> [schema,schema,...]')
        sys.exit(1)
    entity_arg = sys.argv[1]
    schemas_arg = sys.argv[2].split(',') if len(sys.argv) > 2 else []
    print(json.dumps(resolve_tenant_sources(entity_arg, schemas_arg), indent=2))
