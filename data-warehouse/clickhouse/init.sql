-- ── Databases ────────────────────────────────────────────────────────

CREATE DATABASE IF NOT EXISTS raw;
-- Per-source staging and mart databases are created by the generator setup SQL


-- ── RAW — Kafka Engine Tables ────────────────────────────────────────
-- These tables read directly from Kafka topics (no consumer needed)

CREATE TABLE IF NOT EXISTS raw.policies_queue (
  payload String
)
ENGINE = Kafka
SETTINGS
  kafka_broker_list  = 'kafka:9092',
  kafka_topic_list   = 'postgres.public.policies',
  kafka_group_name   = 'clickhouse_policies',
  kafka_format       = 'JSONAsString',
  kafka_num_consumers = 1;

CREATE TABLE IF NOT EXISTS raw.clients_queue (
  payload String
)
ENGINE = Kafka
SETTINGS
  kafka_broker_list  = 'kafka:9092',
  kafka_topic_list   = 'postgres.public.clients',
  kafka_group_name   = 'clickhouse_clients',
  kafka_format       = 'JSONAsString',
  kafka_num_consumers = 1;

CREATE TABLE IF NOT EXISTS raw.claims_queue (
  payload String
)
ENGINE = Kafka
SETTINGS
  kafka_broker_list  = 'kafka:9092',
  kafka_topic_list   = 'postgres.public.claims',
  kafka_group_name   = 'clickhouse_claims',
  kafka_format       = 'JSONAsString',
  kafka_num_consumers = 1;


-- ── RAW — Permanent Storage Tables ──────────────────────────────────
-- Materialised views pipe data from Kafka queues into these tables

CREATE TABLE IF NOT EXISTS raw.policies (
  op           String,
  before_data  String,
  after_data   String,
  ts_ms        UInt64,
  received_at  DateTime DEFAULT now()
)
ENGINE = MergeTree()
ORDER BY (ts_ms);

CREATE TABLE IF NOT EXISTS raw.clients (
  op           String,
  before_data  String,
  after_data   String,
  ts_ms        UInt64,
  received_at  DateTime DEFAULT now()
)
ENGINE = MergeTree()
ORDER BY (ts_ms);

CREATE TABLE IF NOT EXISTS raw.claims (
  op           String,
  before_data  String,
  after_data   String,
  ts_ms        UInt64,
  received_at  DateTime DEFAULT now()
)
ENGINE = MergeTree()
ORDER BY (ts_ms);


-- ── Materialised Views — Kafka Queue → Permanent Storage ─────────────

CREATE MATERIALIZED VIEW IF NOT EXISTS raw.policies_mv TO raw.policies AS
SELECT
  JSONExtractString(payload, '__op')     AS op,
  JSONExtractString(payload, 'before')   AS before_data,
  coalesce(
    nullIf(JSONExtractString(payload, 'after'), ''),
    payload
  )                                      AS after_data,
  JSONExtractUInt(payload, '__ts_ms')    AS ts_ms
FROM raw.policies_queue;

CREATE MATERIALIZED VIEW IF NOT EXISTS raw.clients_mv TO raw.clients AS
SELECT
  JSONExtractString(payload, '__op')     AS op,
  JSONExtractString(payload, 'before')   AS before_data,
  coalesce(
    nullIf(JSONExtractString(payload, 'after'), ''),
    payload
  )                                      AS after_data,
  JSONExtractUInt(payload, '__ts_ms')    AS ts_ms
FROM raw.clients_queue;

CREATE MATERIALIZED VIEW IF NOT EXISTS raw.claims_mv TO raw.claims AS
SELECT
  JSONExtractString(payload, '__op')     AS op,
  JSONExtractString(payload, 'before')   AS before_data,
  coalesce(
    nullIf(JSONExtractString(payload, 'after'), ''),
    payload
  )                                      AS after_data,
  JSONExtractUInt(payload, '__ts_ms')    AS ts_ms
FROM raw.claims_queue;
