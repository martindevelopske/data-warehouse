# Data Pipeline — Architecture & Walkthrough

## Diagram

```
┌─────────────────────────────────────────────────────────────────┐
│                         SOURCE DATABASES                        │
│                                                                 │
│   ┌─────────────────────┐      ┌─────────────────────────────┐  │
│   │  Oracle (GIB)       │      │  PostgreSQL (Insurance)     │  │
│   │  TQ_GIS schema      │      │  public schema              │  │
│   │  2,558 tables       │      │  ~15 tables                 │  │
│   └──────────┬──────────┘      └──────────────┬──────────────┘  │
└──────────────┼─────────────────────────────────┼────────────────┘
               │                                 │
               │ Bulk Loader              CDC via Debezium
               │ (Python, direct          (reads transaction
               │  SELECT *)               log continuously)
               │                                 │
               ▼                                 ▼
                              ┌──────────────────────┐
                              │        Kafka          │
                              │  (message broker)     │
                              │  one topic per bucket │
                              └──────────┬───────────┘
                                         │
                              ┌──────────▼───────────┐
                              │  ClickHouse Kafka     │
                              │  Engine + Materialized│
                              │  View (auto-consume)  │
                              └──────────┬───────────┘
                                         │
               ┌─────────────────────────▼───────────────────────┐
               │                  RAW LAYER                       │
               │             (ClickHouse MergeTree)               │
               │                                                  │
               │  source_table | op | after_data | before_data    │
               │  ─────────────────────────────────────────────   │
               │  gin_policies  | r  | {JSON row} |               │
               │  gin_policies  | u  | {new JSON} | {old JSON}    │
               │  gin_policies  | d  |            | {old JSON}    │
               └─────────────────────────┬───────────────────────┘
                                         │
                                      dbt run
                                         │
               ┌─────────────────────────▼───────────────────────┐
               │               STAGING LAYER                      │
               │           (ClickHouse Views)                     │
               │                                                  │
               │  Unpacks JSON → typed columns                    │
               │  Includes is_deleted flag                        │
               │  One view per source table                       │
               └─────────────────────────┬───────────────────────┘
                                         │
                                      dbt run
                                         │
               ┌─────────────────────────▼───────────────────────┐
               │                MARTS LAYER                       │
               │           (ClickHouse Tables)                    │
               │                                                  │
               │  SCD Type 2 history — full change history        │
               │  pk | col1 | is_deleted | valid_from | valid_to  │
               │  ─────────────────────────────────────────────   │
               │  123 | foo  | false      | 2024-01-01 | 2024-06  │
               │  123 | bar  | false      | 2024-06-01 | 2099-12  │
               └──────────────┬──────────────────────────────────┘
                              │                │
                              │                │ direct SQL
                              │ Cube queries   │ (raw queries for
                              │ ClickHouse     │  list/detail endpoints)
                              ▼                │
               ┌──────────────────────────┐    │
               │     SEMANTIC LAYER       │    │
               │       (Cube.dev)         │    │
               │                         │    │
               │  Pre-defined measures,  │    │
               │  dimensions, SCD filter │    │
               │  baked in per cube      │    │
               │  Playground UI :4000    │    │
               └──────────────┬──────────┘    │
                              │               │
                              └───────┬───────┘
                                      │
               ┌───────────────────────▼─────────────────────────┐
               │             REPORTS SERVICE                       │
               │          (Node.js/Express :5002)                 │
               │                                                  │
               │  Static    — policy / quotation / client reports  │
               │  Transact. — pre-built reports with charts        │
               │  Adhoc     — drag-and-drop query builder          │
               └─────────────────────────────────────────────────┘
```

---

## Step-by-step explanation

### 1. Source Databases

This is where all the business data lives. We have two:

- **Oracle (GIB — General Insurance Business):** The core insurance system. It holds 2,558 tables across the `TQ_GIS` schema covering policies, quotations, clauses, clients, claims, and more. Oracle is a commercial relational database commonly used in large enterprises.
- **PostgreSQL (Insurance):** A secondary source using PostgreSQL (Postgres), an open-source relational database. It holds a smaller set of tables in the `public` schema.

Neither of these databases is modified by the pipeline — we only read from them.

---

### 2. Ingestion — Getting data into the warehouse

There are two separate paths data can take from source into the warehouse, depending on the database:

**Path A — Bulk Loader (used for Oracle/GIB right now)**

A Python script connects directly to Oracle and runs a plain `SELECT *` query on each table. It reads the rows in batches of 5,000 and writes them straight into ClickHouse (the data warehouse). This is a one-time snapshot — it captures all the data that exists at the moment you run it. It does not watch for new changes after the initial load. This is the method we are using right now for GIB because Oracle is not yet configured to support the streaming approach (Change Data Capture — see below).

**Path B — CDC (Change Data Capture) via Debezium (used for Postgres, and the target for Oracle)**

CDC is a technique where instead of querying the database directly, you read the database's internal transaction log — the record the database keeps of every single change (insert, update, delete) that has ever happened, used normally for crash recovery. Debezium is an open-source tool that reads this log and converts each change into a structured event.

For every row change in the source database, Debezium produces an event containing:
- What type of change it was (`c` = create/insert, `u` = update, `d` = delete)
- The new state of the row (after the change)
- The old state of the row (before the change, for updates and deletes)
- A timestamp of when the change happened

This means the pipeline captures not just the current state of the data, but every change as it happens, in real time.

Oracle requires a feature called **ARCHIVELOG mode** to be enabled before Debezium can read its transaction log. This is an Oracle configuration change that needs to be done by a database administrator. Once that is done, Oracle will work the same way as Postgres does today.

---

### 3. Kafka — The Message Broker

Kafka is a distributed message queue. Debezium does not write directly to ClickHouse — it publishes each change event as a message to a Kafka topic (think of a topic like a named channel or queue). This decouples the source database from the warehouse: if ClickHouse is temporarily unavailable, Kafka holds the messages until it comes back, so no events are lost.

Tables are grouped into topics by their volume bucket — how frequently they change:
- **High** — tables with more than 10,000 writes (changes per period)
- **Medium** — 1,000 to 10,000 writes
- **Low** — 100 to 1,000 writes
- **Reference** — fewer than 100 writes (lookup/configuration tables that rarely change)

All tables in the same source, schema, and volume bucket share one Kafka topic. This reduces the number of topics from 2,558 down to 4 for GIB, which is much more manageable.

The bulk loader bypasses Kafka entirely and writes directly to ClickHouse, which is why Kafka does not need to be involved.

---

### 4. ClickHouse Kafka Engine + Materialized View — Auto-consumption

ClickHouse (the data warehouse) has a built-in Kafka engine that acts as a consumer — it continuously reads messages from a Kafka topic as they arrive. For each topic, there is:

- A **Kafka engine table** that connects to the topic and exposes incoming messages as rows
- A **Materialized View (a query that runs automatically)** that reads from that Kafka table and immediately writes each message into the raw landing table below

This means that as soon as Debezium publishes a change to Kafka, ClickHouse picks it up and stores it within seconds — with no manual intervention.

---

### 5. Raw Layer — The Landing Zone

This is the first permanent storage layer in the warehouse. It uses ClickHouse's MergeTree engine (the standard high-performance storage engine in ClickHouse). Every row from every source table lands here.

The schema is intentionally generic — instead of having one table per source table (which would mean 2,558 tables), we have one table per volume bucket:

| Column | What it stores |
|---|---|
| `source_table` | Which source table this row came from (e.g. `gin_policies`) |
| `op` | The operation: `r` (read/snapshot), `c` (create/insert), `u` (update), `d` (delete) |
| `after_data` | The full row after the change, stored as JSON (JavaScript Object Notation — a standard text format for structured data) |
| `before_data` | The full row before the change, stored as JSON (populated for updates and deletes) |
| `ts_ms` | Timestamp of the change in milliseconds |

Everything is stored as JSON at this stage because the columns are different for every source table, and this approach avoids needing to change the warehouse schema every time a source table adds or removes a column.

---

### 6. dbt (data build tool) — Transformation

dbt is a tool that runs SQL (Structured Query Language — the language used to query relational databases) transformation models. It reads from the raw layer and produces clean, structured output in two stages.

**Staging Layer — Views**

For each source table, there is a staging SQL view (a stored query, not a physical copy of the data) that:
- Filters to only the rows for that specific table (using `WHERE source_table = 'gin_policies'`)
- Unpacks every column out of the JSON into properly typed columns (e.g. `JSONExtractString(after_data, 'policy_number') AS policy_number`)
- For delete events, extracts column values from `before_data` instead of `after_data` (since `after_data` is empty when a record is deleted)
- Adds an `is_deleted` flag — `true` for delete events, `false` for everything else

Because it is a view, it does not store data — it just defines the query. Every time something queries `staging.stg_gin_policies`, it runs that query live against the raw layer. This means the staging layer is always real-time — no dbt run needed.

**Marts Layer — History Tables**

For each source table, there is a mart model that produces a full history table using a technique called SCD Type 2 (Slowly Changing Dimension Type 2 — a standard data warehousing pattern for tracking how records change over time). This means every version of every record is kept — nothing is ever overwritten. Instead, each version gets a `valid_from` and `valid_to` date:

- When a record is first created, it gets `valid_from = creation time` and `valid_to = 2099-12-31` (meaning it is the current version)
- When that record is later updated, the old version's `valid_to` is set to the update time, and a new version is inserted with `valid_from = update time` and `valid_to = 2099-12-31`
- When a record is deleted, the final version is marked `is_deleted = true`

This gives you a complete audit trail. You can query the data as it looked at any point in time, and you can always find the current state with `WHERE NOT is_deleted AND valid_to = '2099-12-31 23:59:59'`.

---

### 7. dbt Automation — How Mart Tables Stay Current

Unlike the staging views which are always live, the mart history tables are physical tables that need to be rebuilt when new data arrives. This is handled automatically in two ways:

**After a bulk load**

When you load a table through the Pipeline UI (User Interface), dbt runs automatically as the final step of that same operation. You do not need to click anything extra — the sequence is:

1. Table is bulk loaded from Oracle into the raw layer
2. dbt immediately runs for that table, rebuilding its staging view and mart history table
3. The UI updates to show the load status and dbt completion status together

**CDC (Change Data Capture) background watcher**

The pipeline server runs a background check every minute. It looks at each raw landing table and compares the most recent change timestamp against the last time dbt ran for that table. If new rows have arrived — whether from the Postgres CDC stream or a fresh bulk load — it automatically triggers a dbt run for only those tables that changed.

This means:
- For Postgres, mart tables are refreshed within roughly one minute of a change happening in the source database
- For Oracle (once ARCHIVELOG mode is enabled and CDC is live), the same will apply
- If dbt is already running when new data arrives, the watcher skips that cycle and picks it up on the next one — runs never pile up on top of each other

The watcher only runs dbt for tables that actually have new data, so it never wastes time rebuilding tables that have not changed.

---

### 8. Cube.dev — Semantic Layer

Once data is in the marts layer, it is immediately queryable via ClickHouse's HTTP API. However, every consumer of that data would need to know two things: the exact column names, and the SCD Type 2 filter that must appear on every single query. This is error-prone at scale.

Cube.dev is a **semantic layer** that sits in front of ClickHouse and solves this. It is a separate Docker service (`dw_cube`, running on port 4000) that connects to ClickHouse on the internal Docker network.

**What it does:**

- Holds data model files (in `cube/model/`) that define reusable **measures** (things you count or sum — number of policies, total premium) and **dimensions** (things you group or filter by — branch, status, product)
- Bakes the SCD filter directly into each model so no query can ever accidentally omit it
- Exposes a REST API that accepts a structured query object (list of measures and dimensions) and returns results — consumers do not write SQL
- Provides the **Cube Playground** at `http://localhost:4000`, a browser-based query builder where you can explore the entire data model, run queries interactively, and see the SQL Cube generates

**The data models:**

There is one YAML model file per mart table. Each file defines the base SQL (the table plus the SCD filter), then lists all available measures and dimensions. Cube translates any query against these models into the correct ClickHouse SQL automatically.

| Model file | Cube name | Mart table |
|---|---|---|
| `cube/model/policies.yml` | `Policies` | `gib_marts.gin_policies_history` |
| `cube/model/quotations.yml` | `Quotations` | `gib_marts.gin_quotations_history` |
| `cube/model/clients.yml` | `Clients` | `crm_marts.tqc_clients_history` |
| `cube/model/agencies.yml` | `Agencies` | `crm_marts.tqc_agencies_history` |

---

### 9. Reports Service — Reporting UI

The Reports Service is a Node.js web application (running on port 5002, outside Docker) that provides the user-facing reporting interface. It sits on top of both ClickHouse (for raw queries) and Cube (for semantic layer queries).

It has three sections:

**Static** — A sidebar browser for individual records. Select a policy or quotation and see a full formatted report rendered server-side using Handlebars templates. Each report includes the policyholder (fetched from the CRM clients table) and the agent (fetched from the agencies table). Select a client to see a full profile card with all ~300 fields grouped into sections.

**Transactional** — A set of nine pre-built analytical reports (policy status breakdown, agent leaderboard, branch performance, product mix, expiring policies, monthly new business trend, quotation pipeline, top clients, renewal pipeline). Each report runs a vetted SQL query against ClickHouse and renders the result as a Chart.js chart above a formatted data table.

**Adhoc** — A drag-and-drop query builder. Users select a table, drag column chips into "Select Fields" and "Group By" zones, pick aggregations for numeric columns (SUM / AVG / COUNT / etc.), set a row limit, and run the query — all without writing SQL. The backend validates the table against a security allowlist and always appends the SCD filter before executing.

The Reports Service queries Cube through a server-side proxy endpoint (`POST /api/cube/load`) so the Cube API secret is never exposed to the browser. For the Cube Playground and direct API exploration during development, port 4000 is accessible directly.
