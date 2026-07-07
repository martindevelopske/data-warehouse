# Insurance Data Warehouse — POC

## Stack
- PostgreSQL 16 — source DB
- Kafka 7.6 (KRaft — no ZooKeeper) — message broker
- Debezium 2.6 — CDC
- ClickHouse 24.3 — warehouse
- dbt (dbt-clickhouse) — transformations

## UIs
- Kafka UI:        http://localhost:8080
- ClickHouse Play: http://localhost:8123/play
- Kafka Connect:   http://localhost:8083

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
