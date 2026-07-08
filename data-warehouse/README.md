# Insurance Data Warehouse — POC

## Stack
- PostgreSQL 16 — source DB
- Kafka 7.6 (KRaft — no ZooKeeper) — message broker
- Debezium 2.6 — CDC
- ClickHouse 24.3 — warehouse
- dbt (dbt-clickhouse) — transformations
- Cube.dev 1.7 — semantic layer / analytics API
- Reports Service (Node.js/Express) — reporting UI and API

## UIs
- Kafka UI:          http://localhost:8080
- ClickHouse Play:   http://localhost:8123/play
- Kafka Connect:     http://localhost:8083
- Cube Playground:   http://localhost:4000
- Reports Service:   http://localhost:5002

## Running the POC

### Step 1 — Start all services
```
docker compose up -d
```

### Step 2 — Wait for services to be healthy
```
docker compose ps
```

### Step 3 — Register Debezium connector
```
curl -X POST http://localhost:8083/connectors \
  -H "Content-Type: application/json" \
  -d @debezium/connector-config.json
```

### Step 4 — Verify topics in Kafka UI
Open http://localhost:8080 and check topics:
- postgres.public.policies
- postgres.public.clients
- postgres.public.claims

### Step 5 — Verify raw data in ClickHouse
Open http://localhost:8123/play and run:
```
SELECT * FROM raw.policies LIMIT 10;
```

### Step 6 — Install dbt and run models
```
cd dbt
pip install dbt-clickhouse
dbt run
```

### Step 7 — Verify point-in-time queries
Make some changes in PostgreSQL:
```
docker exec -it dw_postgres psql -U postgres -d insurance
UPDATE policies SET status = 'authorized' WHERE policy_id = 1;
UPDATE policies SET status = 'lapsed'     WHERE policy_id = 1;
```

Re-run dbt:
```
dbt run
```

Run verification queries in ClickHouse Play:
See verify/point_in_time_test.sql

### Stopping
```
docker compose down
docker compose down -v   # also removes volumes
```

---

## Cube.dev — Semantic Layer

Cube runs as a Docker service (`dw_cube`) and connects to ClickHouse internally. It exposes a query API and an interactive Playground UI for exploring the data model without writing SQL.

### What Cube provides
- Pre-defined measures and dimensions for all four mart tables
- The SCD Type 2 filter (`NOT is_deleted AND valid_to = '2099-12-31 23:59:59'`) baked into every cube — no query can accidentally omit it
- A REST API and SQL API that the Reports Service queries
- The Cube Playground at http://localhost:4000 — a full interactive query builder UI

### Data model files
Located in `cube/model/`. One YAML file per mart table:

| File | Cube name | Source table |
|---|---|---|
| `policies.yml` | `Policies` | `gib_marts.gin_policies_history` |
| `quotations.yml` | `Quotations` | `gib_marts.gin_quotations_history` |
| `clients.yml` | `Clients` | `crm_marts.tqc_clients_history` |
| `agencies.yml` | `Agencies` | `crm_marts.tqc_agencies_history` |

### Adding a new cube
Create a new YAML file in `cube/model/`. Always use the `sql:` subquery form (not `sql_table:`) so you can include the SCD filter:

```yaml
cubes:
  - name: Claims
    sql: >
      SELECT * FROM gib_marts.gin_claims_history
      WHERE NOT is_deleted AND valid_to = '2099-12-31 23:59:59'
    dimensions:
      - name: status
        sql: clm_status
        type: string
    measures:
      - name: count
        type: count
```

Then restart Cube: `docker compose restart cube`

---

## Reports Service

A Node.js/Express server (port 5002) that provides three reporting interfaces over the warehouse:

| Interface | Description |
|---|---|
| **Static** | Browse and view individual policy, quotation, and client records |
| **Transactional** | Pre-built analytical reports with Chart.js charts |
| **Adhoc** | Drag-and-drop query builder for custom queries |

The reports service queries both ClickHouse directly (for raw SQL) and Cube (via a proxy endpoint that keeps the API secret server-side). See `reports-service/DOCUMENTATION.md` for full developer documentation.
