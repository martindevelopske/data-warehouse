# GIB Reports Service — Developer Documentation

## Table of Contents

1. [Overview](#1-overview)
2. [Architecture](#2-architecture)
3. [Data Layer — ClickHouse](#3-data-layer--clickhouse)
4. [Semantic Layer — Cube.dev](#4-semantic-layer--cubedev)
5. [Server (`server.ts`)](#5-server-serverts)
6. [The Three UI Sections](#6-the-three-ui-sections)
7. [Static Reports — How They Work](#7-static-reports--how-they-work)
8. [Transactional Reports — How They Work](#8-transactional-reports--how-they-work)
9. [Adhoc Builder — How It Works](#9-adhoc-builder--how-it-works)
10. [How to Add a New Transactional Report](#10-how-to-add-a-new-transactional-report)
11. [How to Modify an Existing Transactional Report](#11-how-to-modify-an-existing-transactional-report)
12. [How to Add a Chart to a Transactional Report](#12-how-to-add-a-chart-to-a-transactional-report)
13. [How to Change the Policy or Quotation Report Template](#13-how-to-change-the-policy-or-quotation-report-template)
14. [How to Add a Table to the Adhoc Builder](#14-how-to-add-a-table-to-the-adhoc-builder)
15. [How to Add or Modify a Cube Data Model](#15-how-to-add-or-modify-a-cube-data-model)
16. [API Reference](#16-api-reference)
17. [Running the Service](#17-running-the-service)

---

## 1. Overview

The Reports Service is a Node.js/Express server that provides three types of reporting interfaces over the GIB insurance data warehouse. It sits on top of two data backends: **ClickHouse** for raw SQL queries and **Cube.dev** as a semantic layer for pre-defined analytics.

| Section | What it does |
|---|---|
| **Static** | Browse individual policies, quotations, and clients. Click a record to view a full formatted HTML report. |
| **Transactional** | Pre-built analytical reports with chart + data table. Each report runs a vetted SQL query against ClickHouse. |
| **Adhoc** | Drag-and-drop query builder. Users pick a table, drag columns into Select and Group By zones, and run custom queries without writing SQL. |

**Tech stack:**

| Component | Role |
|---|---|
| Express | HTTP server and API routing |
| Handlebars | Server-side HTML templating for static policy/quotation reports |
| ClickHouse | Analytics database — holds all warehouse data |
| Cube.dev | Semantic layer — defines reusable measures/dimensions over ClickHouse, powers the Cube Playground |
| Chart.js | Browser-side charting library for the Transactional tab |
| Plain HTML/CSS/JS | Browser UI — no framework, no build step |

---

## 2. Architecture

```
browser (public/index.html)
        │
        │  GET /api/policies, /api/quotations, /api/clients
        │  GET /api/reports, GET /api/reports/:id
        │  GET /api/schema
        │  POST /api/adhoc
        │  POST /api/cube/load        ← Cube proxy (browser never talks to Cube directly)
        │  GET /report/policy/*       ← rendered HTML page
        │  GET /report/quotation/:id  ← rendered HTML page
        ▼
  server.ts  (Express, port 5002)
        │                    │
        │ clickhouse.ts       │ cube.ts
        │ raw SQL queries     │ Cube REST API proxy
        ▼                    ▼
  ClickHouse :8123       Cube.dev :4000
  (Docker: dw_clickhouse) (Docker: dw_cube)
        ▲                    │
        └────────────────────┘
         Cube queries ClickHouse internally
```

The reports service is the **only** backend the browser talks to. The Cube API secret never leaves the server — the browser posts a query config to `/api/cube/load`, the server signs it with the secret and forwards it to Cube, then returns the result.

**Full file layout:**

```
data-warehouse/
├── docker-compose.yml       # all infrastructure services
└── cube/                    # Cube configuration (mounted into the dw_cube container)
    ├── cube.js              # minimal Cube config (mostly env-driven)
    └── model/
        ├── policies.yml     # Policies cube
        ├── quotations.yml   # Quotations cube
        ├── clients.yml      # Clients cube
        └── agencies.yml     # Agencies cube

reports-service/
├── server.ts                # all Express routes, REPORTS array, Cube proxy
├── clickhouse.ts            # query() helper — raw ClickHouse HTTP client
├── cube.ts                  # cubeLoad() helper — Cube REST API client + JWT signing
├── package.json
├── public/
│   └── index.html           # entire browser UI — Static, Transactional, Adhoc sections
└── templates/
    ├── policy.html          # Handlebars template for the policy HTML report
    └── quotation.html       # Handlebars template for the quotation HTML report
```

---

## 3. Data Layer — ClickHouse

### Connection

`clickhouse.ts` creates a single ClickHouse HTTP client pointed at `http://localhost:8123`:

```typescript
import { createClient } from '@clickhouse/client'

export const ch = createClient({ url: 'http://localhost:8123' })

export async function query<T>(sql: string): Promise<T[]> {
  const result = await ch.query({ query: sql, format: 'JSONEachRow' })
  return result.json<T>()
}
```

Every direct query in `server.ts` calls `query(sql)` and gets back an array of plain objects. No ORM, no query builder — raw SQL strings only.

### Databases and tables

| ClickHouse database | Table | Source system | Contents |
|---|---|---|---|
| `gib_marts` | `gin_policies_history` | GIB Core | All insurance policies, SCD Type 2 |
| `gib_marts` | `gin_quotations_history` | GIB Core | All quotations, SCD Type 2 |
| `crm_marts` | `tqc_clients_history` | CRM | Client master data, SCD Type 2 |
| `crm_marts` | `tqc_agencies_history` | CRM | Agent/broker data, SCD Type 2 |

These tables are populated by:
1. The CDC pipeline (Debezium → Kafka → ClickHouse streaming for ongoing changes)
2. Bulk loads via the Pipeline UI for historical data
3. dbt transformations that build the `_history` mart tables from staging

### The SCD Type 2 filter — critical

All mart tables are **SCD Type 2**: every change to a record creates a new row with `valid_from` / `valid_to` timestamps and an `is_deleted` flag. The "current" version of any record is always:

```sql
WHERE NOT is_deleted AND valid_to = '2099-12-31 23:59:59'
```

**Every direct SQL query in this service must include this filter.** If you forget it you get all historical versions of every record — potentially 10× the rows you expect. The Cube data models handle this automatically (it is baked into each cube's `sql:` definition), so you only need to remember this when writing raw ClickHouse SQL in `server.ts`.

### Cross-database queries

ClickHouse allows queries across databases on the same server using `database.table` notation. The Top Clients report joins GIB policies with CRM clients:

```sql
FROM gib_marts.gin_policies_history p
LEFT JOIN crm_marts.tqc_clients_history c
  ON toInt64(p.pol_prp_code) = toInt64(c.clnt_code)
  AND NOT c.is_deleted AND c.valid_to = '2099-12-31 23:59:59'
```

Note the `toInt64()` cast — the join key is stored as `Float64` in the source data (an Oracle artifact), so it must be cast to integer on both sides before joining.

---

## 4. Semantic Layer — Cube.dev

### What Cube is and why it is here

Cube.dev is a **semantic layer** that sits in front of ClickHouse. Instead of every part of the codebase writing its own raw SQL, you define your metrics and dimensions once in Cube's data model files and then query them via Cube's API. This gives you:

- **Single source of truth** for how metrics are calculated — e.g. "total premium" is defined once, not in ten different SQL strings
- **Automatic SCD filter** — the filter is baked into each cube, so no query can accidentally omit it
- **Pre-aggregations** — Cube can materialise rollup tables so repeated dashboard queries are fast
- **Cube Playground** — a full interactive query builder UI at `http://localhost:4000` for exploring data without writing SQL

### How Cube connects to ClickHouse

Cube runs as a Docker container (`dw_cube`, port 4000) on the same Docker network as ClickHouse (`dw_clickhouse`). Connection is configured via environment variables in `docker-compose.yml`:

```yaml
CUBEJS_DB_TYPE: clickhouse
CUBEJS_DB_HOST: clickhouse     # Docker service name, resolves to dw_clickhouse
CUBEJS_DB_PORT: 8123
CUBEJS_DB_USER: default
CUBEJS_DB_PASS: ""
CUBEJS_API_SECRET: gib-warehouse-dev-secret-2024
CUBEJS_DEV_MODE: "true"
```

`CUBEJS_DEV_MODE=true` enables the Playground UI and disables authentication enforcement (suitable for a development/POC environment). In production you would set `CUBEJS_DEV_MODE=false` and issue JWT tokens with proper expiry per user.

### Data models

Each table has a corresponding YAML model file in `data-warehouse/cube/model/`. The model defines:

- **`sql:`** — the base SQL for the cube (always includes the SCD filter)
- **`dimensions:`** — string, time, and number columns you can GROUP BY or filter on
- **`measures:`** — aggregations (count, sum, avg, etc.) you can SELECT

| Model file | Cube name | ClickHouse source |
|---|---|---|
| `policies.yml` | `Policies` | `gib_marts.gin_policies_history` |
| `quotations.yml` | `Quotations` | `gib_marts.gin_quotations_history` |
| `clients.yml` | `Clients` | `crm_marts.tqc_clients_history` |
| `agencies.yml` | `Agencies` | `crm_marts.tqc_agencies_history` |

Example — the Policies cube structure:

```yaml
cubes:
  - name: Policies
    sql: >
      SELECT *
      FROM gib_marts.gin_policies_history
      WHERE NOT is_deleted
        AND valid_to = '2099-12-31 23:59:59'    # SCD filter baked in

    dimensions:
      - name: status
        sql: pol_policy_status
        type: string

      - name: branch
        sql: pol_brn_sht_desc
        type: string

      - name: wef_date
        sql: pol_wef_dt
        type: time                              # time dimensions enable granularity (month, year, etc.)

    measures:
      - name: count
        type: count

      - name: total_premium
        sql: pol_basic_premium
        type: sum
```

A Cube query for "policies per branch" looks like:

```json
{
  "measures": ["Policies.count", "Policies.total_premium"],
  "dimensions": ["Policies.branch"],
  "order": { "Policies.total_premium": "desc" }
}
```

Cube generates the SQL, runs it against ClickHouse, and returns:

```json
{
  "data": [
    { "Policies.branch": "NBI", "Policies.count": "30862", "Policies.total_premium": "0" },
    ...
  ]
}
```

### The `cube.ts` helper

`cube.ts` in the reports service handles two things: signing a JWT token with the Cube API secret, and posting queries to Cube's REST API.

```typescript
// signs a fresh HS256 JWT using Node's built-in crypto — no external dependency
function cubeToken(): string { ... }

// posts a query to Cube and returns the result
export async function cubeLoad(query: CubeQuery): Promise<CubeResult>

// convenience wrapper — returns just the data array
export async function cubeData(query: CubeQuery): Promise<Record<string, unknown>[]>
```

The JWT is generated fresh on every call (stateless). In dev mode Cube does not verify the signature, but the code is production-ready: swap in the real secret and it works without changes.

### The `/api/cube/load` proxy

The browser never contacts Cube directly. All Cube queries go through `POST /api/cube/load` in the reports service. This keeps the Cube API secret server-side and lets you add server-side validation or rate limiting later if needed.

The browser sends a Cube query object:

```json
{
  "measures": ["Policies.count"],
  "dimensions": ["Policies.status"]
}
```

The server adds the Authorization header and forwards it to `http://localhost:4000/cubejs-api/v1/load`, then returns the full Cube response to the browser.

### Cube Playground

Open `http://localhost:4000` in a browser while the stack is running. The Playground lets you:
- Browse all cubes and their measures/dimensions
- Build and execute queries interactively
- See the generated SQL
- Export query configs that you can paste into `cubeLoad()` calls in your code

---

## 5. Server (`server.ts`)

The server has five logical sections:

### 5.1 Template helpers (Handlebars)

Registered once at startup. Available in all `.html` templates:

| Helper | Input | Output |
|---|---|---|
| `{{date v}}` | datetime string | first 10 chars (YYYY-MM-DD), or `—` |
| `{{currency v}}` | number | `1,234,567.89` (en-KE locale) |
| `{{status_label v}}` | status code | `Active`, `Lapsed`, `Cancelled`, `Renewed`, `Expired` |
| `{{eq a b}}` | two values | boolean — used in `{{#if (eq x y)}}` |
| `{{or a b}}` | two values | first truthy value |

### 5.2 List endpoints

Power the Static section's sidebar. Return a narrow set of columns (not `SELECT *`) for performance, limited to 200 rows each.

- `GET /api/policies` — policies ordered by `pol_wef_dt DESC`
- `GET /api/quotations` — quotations ordered by `quot_date DESC`
- `GET /api/clients` — clients ordered by `clnt_name ASC`
- `GET /api/clients/:id` — full detail for one client (all ~300 columns via `SELECT * EXCEPT (is_deleted, valid_to)`)

### 5.3 Helper functions for report enrichment

Two async functions run as secondary lookups when rendering a policy or quotation HTML report:

**`fetchClient(prpCode)`** — looks up the policyholder from `crm_marts.tqc_clients_history` by `clnt_code`. Applies `trimDots()` to clean name fields that carry leading/trailing dots from the Oracle source. Returns `null` if not found.

**`fetchAgent(agntCode)`** — looks up the agent from `crm_marts.tqc_agencies_history` by `agn_code`. Returns `null` if not found.

Both run concurrently with the history query via `Promise.all` — three ClickHouse queries fire at the same time.

### 5.4 HTML report endpoints

- `GET /report/policy/*` — the `*` wildcard captures the full policy number (which may contain slashes, e.g. `P/001/2024/00001`). Runs three concurrent queries: current record, change history (last 50 versions), client, agent. Renders `templates/policy.html` via Handlebars.

- `GET /report/quotation/:id` — same pattern using `quot_code` (integer). Renders `templates/quotation.html`.

### 5.5 Transactional reports

The `REPORTS` array defines all pre-built reports. Each entry:

```typescript
{
  id:          string,  // URL-safe identifier, used in the route and CHART_CONFIGS
  title:       string,  // display name
  description: string,  // one-line summary
  icon:        string,  // emoji on the card
  category:    string,  // chip label
  sql:         string,  // full ClickHouse SQL — must include the SCD filter
}
```

- `GET /api/reports` — returns the list without the `sql` field (metadata only)
- `GET /api/reports/:id` — runs the SQL and returns `{ title, description, columns, rows }`

### 5.6 Adhoc builder backend

- `GET /api/schema` — queries `system.columns` to return column names and types for all allowed tables. Used to populate the column chip list in the Adhoc tab.

- `POST /api/adhoc` — receives a JSON config, builds safe SQL from it, runs it, returns `{ columns, rows }`. The table name is validated against `ALLOWED_TABLES`. Column names are backtick-quoted to prevent injection. The SCD filter is always appended automatically.

### 5.7 Cube proxy

- `POST /api/cube/load` — receives a Cube query object from the browser, adds the Authorization header (signed JWT using the shared API secret), forwards it to `http://localhost:4000/cubejs-api/v1/load`, and returns the full Cube response. The Cube API secret never reaches the browser.

---

## 6. The Three UI Sections

The entire UI is a single file: `public/index.html`. No external dependencies, no build step. The page loads, makes API calls, and renders everything client-side. Chart.js is loaded from a CDN (`<script src="https://cdn.jsdelivr.net/npm/chart.js@4/...">`).

The three sections are plain `<div>` elements — all exist in the DOM at all times. Only the one with class `active` is displayed (`display: flex`). Switching sections via `switchSection()` toggles `active` and fires a lazy-load if needed:

```
                 ┌─ section-static        (default, loaded at startup)
main-tabs switch ─── section-transactional (lazy: loads report list on first switch)
                 └─ section-adhoc         (lazy: loads schema on first switch)
```

---

## 7. Static Reports — How They Work

### Sidebar list

On page load, `loadList('policies')` calls `GET /api/policies` and renders each row as a clickable list item. Searching (`filterList()`) is client-side — it stringifies each record and does a case-insensitive includes check.

### Policy / Quotation reports

When a user clicks a record, `openReport()` injects an `<iframe>` pointing to `/report/policy/<policy_no>` or `/report/quotation/<quot_code>`. The server renders the full HTML page server-side using Handlebars and streams it into the iframe.

The template receives four variables:

| Variable | Type | Contents |
|---|---|---|
| `policy` / `quotation` | object | All columns from the current record |
| `history` | array | Last 50 version rows (status + premium changes) |
| `client` | object or null | Policyholder data from CRM |
| `agent` | object or null | Agent/broker data from CRM |
| `generatedAt` | string | ISO timestamp of when the report was rendered |

### Client detail view

When a client is clicked, `openReport()` does **not** use an iframe. Instead it:
1. Calls `GET /api/clients/:id` to get all ~300 columns
2. Groups columns into sections (Identity, Contact, Address, etc.) using `getGroup()` in the browser JS
3. Renders an inline HTML card directly into the `#content` div

Fields not matching any known group fall into a "System" catch-all section.

---

## 8. Transactional Reports — How They Work

On first switch to the Transactional tab, `loadTxReports()` calls `GET /api/reports` and renders a sidebar card for each report.

When a card is clicked, `openTxReport(id)`:
1. Calls `GET /api/reports/:id` — the server runs the raw ClickHouse SQL and returns `{ columns, rows }`
2. Passes the result to `renderChart(id, columns, rows)` — draws a Chart.js chart above the table
3. Passes the result to `renderTable(columns, rows)` — draws the formatted data table below

### Charts

Each report has an optional entry in `CHART_CONFIGS` (in `index.html`):

```javascript
const CHART_CONFIGS = {
  'policy-status':      { type: 'doughnut', labelKey: 'Status',   valueKey: 'Policies',      title: 'Policy Distribution' },
  'agent-leaderboard':  { type: 'bar',      labelKey: 'Agent',    valueKey: 'Total_Premium', horizontal: true },
  'monthly-trend':      { type: 'line',     labelKey: 'Month',    valueKey: 'Policies',      title: 'New Policies per Month' },
  // ...
}
```

Reports without a `CHART_CONFIGS` entry show only the table. Chart types supported: `doughnut`, `bar` (vertical or horizontal with `horizontal: true`), `line`.

### Data table

`renderTable()` is a shared utility function used by both Transactional and Adhoc sections. It:
- Detects numeric columns by sampling the first 20 rows
- Right-aligns and formats numbers with `toLocaleString()`
- Formats nulls as an em-dash `—`
- Sticks the header row while scrolling

### Relationship to Cube

The current transactional reports run their SQL directly against ClickHouse (via `GET /api/reports/:id`). Cube is available for the browser to use via `POST /api/cube/load` for any future reports or dashboard widgets that need Cube's query API (time granularities, pre-aggregations, cross-cube joins). The chart rendering code is shared and works with data from either source.

---

## 9. Adhoc Builder — How It Works

**Schema load:** On first switch to Adhoc, `loadSchema()` calls `GET /api/schema`. The response is a nested object: `schema[database][table] = [{name, type}, ...]`. Cached in memory for the session.

**Column chips:** Each column is a draggable chip. The badge (D = Dimension, M = Measure) is based on the ClickHouse column type — `Float`, `Int`, `UInt`, `Decimal` are Measures; everything else is a Dimension.

**Drag and drop:** Uses the native HTML5 Drag and Drop API. `ondragstart` stores the column in `draggingCol`. `ondrop` adds it to `adhocSelect` or `adhocGroupBy` and re-renders the drop zone.

**Aggregation picker:** When a Measure is dropped into Select Fields, an inline `<select>` appears on its chip. Options: SUM / AVG / COUNT / COUNT_DISTINCT / MAX / MIN / NONE.

**Query execution:** `runAdhoc()` posts to `POST /api/adhoc`:

```json
{
  "table":   "gib_marts.gin_policies_history",
  "fields":  [{ "col": "pol_policy_status", "agg": "none" }, { "col": "pol_basic_premium", "agg": "sum" }],
  "groupBy": ["pol_policy_status"],
  "limit":   100
}
```

The server builds SQL from this config, always appending the SCD filter, and caps results at 1000 rows.

---

## 10. How to Add a New Transactional Report

Open `server.ts` and add an entry to the `REPORTS` array (~line 255).

### Step 1 — Write and test the SQL in ClickHouse

Run your SQL in the ClickHouse HTTP interface (`http://localhost:8123/play`) or `clickhouse-client` first. Always include the SCD filter:

```sql
WHERE NOT is_deleted AND valid_to = '2099-12-31 23:59:59'
```

Use descriptive `AS` aliases — they become the table headers and `labelKey`/`valueKey` values for the chart config.

### Step 2 — Add the report object to the REPORTS array

```typescript
{
  id:          'claims-by-branch',
  title:       'Claims by Branch',
  description: 'Total claim count and value by branch office',
  icon:        '🏥',
  category:    'Operations',
  sql: `
    SELECT
      clm_brn_sht_desc  AS Branch,
      count()           AS Claims,
      round(sum(clm_amount), 2) AS Total_Amount
    FROM gib_marts.gin_claims_history
    WHERE NOT is_deleted AND valid_to = '2099-12-31 23:59:59'
    GROUP BY Branch
    ORDER BY Claims DESC
  `,
},
```

### Step 3 — Optionally add a chart config in `index.html`

Find `CHART_CONFIGS` in `index.html` and add an entry matching the report `id`:

```javascript
'claims-by-branch': { type: 'bar', labelKey: 'Branch', valueKey: 'Claims', horizontal: true },
```

See [section 12](#12-how-to-add-a-chart-to-a-transactional-report) for the full chart config reference.

### Step 4 — Restart the server

```bash
cd /home/ubuntu/turnkey/reports-service
pkill -f "tsx server" ; nohup npx tsx server.ts > /tmp/reports-server.log 2>&1 &
```

The new card appears in the sidebar immediately.

### Tips for good SQL

- Numeric columns should use `round(..., 2)` to avoid float display noise.
- For date ranges: `today()`, `today() - INTERVAL 30 DAY`, `toDate(column)`.
- Cross-database joins require `toInt64()` on both sides of the join key.
- Use `LIMIT` on detail-level reports. Aggregate reports (GROUP BY) rarely need it.

---

## 11. How to Modify an Existing Transactional Report

Find the report by `id` in the `REPORTS` array in `server.ts` (~line 255).

**Common SQL changes:**

| Change | What to edit |
|---|---|
| Add a column | Add `col_name AS Alias,` to the SELECT |
| Change the time window | `today() - INTERVAL 30 DAY` → `today() - INTERVAL 90 DAY` |
| Change the row limit | `LIMIT 20` → `LIMIT 50` |
| Add a WHERE filter | `AND pol_brn_sht_desc = 'NBI'` before GROUP BY |
| Change sort order | `ORDER BY Total_Premium DESC` → `ORDER BY Policies DESC` |

**Metadata changes** (title, description, icon, category) — edit the field directly, no restart needed since metadata is in memory but the API re-reads from the same array.

**Changing the `id`** — if you do this, also update the `CHART_CONFIGS` key in `index.html` and any external links that reference the old id.

After any SQL change, restart the server:

```bash
cd /home/ubuntu/turnkey/reports-service
pkill -f "tsx server" ; nohup npx tsx server.ts > /tmp/reports-server.log 2>&1 &
```

---

## 12. How to Add a Chart to a Transactional Report

Charts are defined in `CHART_CONFIGS` inside `public/index.html`. The key is the report `id`. No server restart is needed — `index.html` is a static file served directly.

```javascript
const CHART_CONFIGS = {
  'your-report-id': {
    type:       'bar',          // 'bar' | 'line' | 'doughnut'
    labelKey:   'Branch',       // column name to use as X axis / doughnut label
    valueKey:   'Total_Premium',// column name to use as the data value
    horizontal: true,           // optional — flips bar chart to horizontal (good for long labels)
    title:      'My Chart',     // optional — shown in chart legend area
  },
}
```

**Choosing the right chart type:**

| Data shape | Best type |
|---|---|
| A few categories with a count or sum (status, product type) | `doughnut` |
| Ranked list (top agents, branches by premium) | `bar` with `horizontal: true` |
| Time series (monthly trend, weekly new business) | `line` |
| Comparing categories side by side | `bar` (vertical) |

**The `labelKey` and `valueKey`** must match the column alias exactly as it appears in the SQL's `AS` clause. For example, if the SQL has `count() AS Policies`, the `valueKey` is `'Policies'`.

If a report has no entry in `CHART_CONFIGS`, only the data table is shown — no chart, no error.

---

## 13. How to Change the Policy or Quotation Report Template

Templates are in `templates/policy.html` and `templates/quotation.html`. They use **Handlebars** syntax. Changes take effect immediately on the next request — no server restart needed (templates are read from disk on every request).

### Available variables

**Policy template (`policy.html`):**

| Variable | What it contains |
|---|---|
| `{{policy.pol_policy_no}}` | Policy number |
| `{{policy.pol_policy_status}}` | Status code (A, L, C, RN, …) |
| `{{policy.pol_basic_premium}}` | Basic premium (Float64) |
| `{{policy.pol_wef_dt}}` | Cover start date (datetime string) |
| `{{policy.pol_wet_dt}}` | Cover end date (datetime string) |
| `{{policy.pol_brn_sht_desc}}` | Branch name |
| `{{policy.pol_agnt_sht_desc}}` | Agent short code |
| `{{policy.pol_pro_sht_desc}}` | Product name |
| `{{policy.pol_cur_symbol}}` | Currency symbol |
| `{{#each history}}` | Array of historical change rows |
| `{{client.display_name}}` | Cleaned policyholder name |
| `{{client.clnt_email_addrs}}` | Policyholder email |
| `{{client.clnt_tel}}` | Policyholder phone |
| `{{client.clnt_physical_addrs}}` | Policyholder address |
| `{{client.clnt_pin}}` | Policyholder PIN |
| `{{client.clnt_id_reg_no}}` | Policyholder ID number |
| `{{agent.agn_name}}` | Agent full name |
| `{{agent.agn_sht_desc}}` | Agent short code |
| `{{agent.agn_email_address}}` | Agent email |
| `{{agent.agn_tel1}}` | Agent phone |
| `{{agent.agn_agent_commission}}` | Agent commission rate |
| `{{generatedAt}}` | ISO timestamp when the report was generated |

Any other column from `gin_policies_history` is available as `{{policy.col_name}}`.

**Quotation template (`quotation.html`):** same structure; main object is `{{quotation.*}}` with `quot_*` prefixed fields. Client and agent variables are identical.

### Handlebars syntax quick reference

```handlebars
{{value}}                          — output a value (HTML-escaped)
{{{value}}}                        — output raw HTML (not escaped)
{{#if client}}...{{/if}}          — conditional block
{{#unless value}}...{{/unless}}   — inverse conditional
{{#each history}}...{{/each}}     — loop; use {{this.field}} inside
{{date value}}                     — formats datetime to YYYY-MM-DD
{{currency value}}                 — formats number to 1,234,567.89
{{status_label value}}             — converts status code to readable label
{{#if (eq value "A")}}...{{/if}}  — equality check inside conditional
```

### Adding a field that isn't currently fetched

If the field you want is not in `fetchClient()` or `fetchAgent()`, add it to the `SELECT` in `server.ts`:

```typescript
// fetchClient() — add columns to this SELECT
SELECT
  clnt_code, clnt_sht_desc, clnt_name, ...,
  clnt_occupation,      -- ← add here
  clnt_employer_name
FROM crm_marts.tqc_clients_history
```

Then reference it in the template as `{{client.clnt_occupation}}`. This requires a server restart.

---

## 14. How to Add a Table to the Adhoc Builder

Three places need updating.

### Step 1 — Add to `ALLOWED_TABLES` in `server.ts`

```typescript
const ALLOWED_TABLES = new Set([
  'gib_marts.gin_policies_history',
  'gib_marts.gin_quotations_history',
  'crm_marts.tqc_clients_history',
  'crm_marts.tqc_agencies_history',
  'gib_marts.gin_claims_history',     // ← add here
])
```

This is the security allowlist — the server rejects any table not in this set.

### Step 2 — Add to the `/api/schema` query in `server.ts`

```sql
WHERE (database,table) IN (
  ('gib_marts','gin_policies_history'),
  ('gib_marts','gin_quotations_history'),
  ('crm_marts','tqc_clients_history'),
  ('crm_marts','tqc_agencies_history'),
  ('gib_marts','gin_claims_history')   -- ← add here
)
```

### Step 3 — Add to the dropdown in `public/index.html`

```html
<select id="adhoc-table" onchange="loadColumns()">
  <option value="gib_marts.gin_policies_history">Policies</option>
  <option value="gib_marts.gin_quotations_history">Quotations</option>
  <option value="crm_marts.tqc_clients_history">Clients</option>
  <option value="crm_marts.tqc_agencies_history">Agencies</option>
  <option value="gib_marts.gin_claims_history">Claims</option>  <!-- add here -->
</select>
```

The `value` must exactly match the `database.table` format used above.

Restart the server after `server.ts` changes. The HTML change takes effect immediately.

---

## 15. How to Add or Modify a Cube Data Model

Cube model files live in `data-warehouse/cube/model/`. Changes are picked up when Cube restarts — either restart the container or use `docker compose restart cube`.

### Adding a new cube (new table)

Create a new YAML file, e.g. `data-warehouse/cube/model/claims.yml`:

```yaml
cubes:
  - name: Claims
    # Always use a sql: subquery so the SCD filter is baked in.
    # Never use sql_table: — it bypasses the filter.
    sql: >
      SELECT *
      FROM gib_marts.gin_claims_history
      WHERE NOT is_deleted
        AND valid_to = '2099-12-31 23:59:59'

    dimensions:
      - name: id
        sql: clm_code
        type: number
        primary_key: true

      - name: policy_no
        sql: clm_pol_policy_no
        type: string
        title: Policy Number

      - name: status
        sql: clm_status
        type: string
        title: Claim Status

      - name: branch
        sql: clm_brn_sht_desc
        type: string
        title: Branch

      - name: claim_date
        sql: clm_date_logged
        type: time           # type: time enables month/year granularity in Cube queries
        title: Date Logged

    measures:
      - name: count
        type: count
        title: Number of Claims

      - name: total_amount
        sql: clm_amount
        type: sum
        title: Total Claim Amount

      - name: avg_amount
        sql: clm_amount
        type: avg
        title: Average Claim Amount
```

Then restart Cube:

```bash
cd /home/ubuntu/turnkey/data-warehouse
docker compose restart cube
```

### Adding a measure to an existing cube

Open the relevant YAML file and add a new entry under `measures:`:

```yaml
    measures:
      # existing measures ...

      - name: net_premium          # ← new measure
        sql: pol_nett_premium
        type: sum
        title: Net Premium
```

### Adding a dimension to an existing cube

Add a new entry under `dimensions:`:

```yaml
    dimensions:
      # existing dimensions ...

      - name: underwriter          # ← new dimension
        sql: pol_underwriter
        type: string
        title: Underwriter
```

### Dimension types

| Type | Use for |
|---|---|
| `string` | Text fields — status codes, names, branch codes |
| `number` | Numeric identifiers (not for aggregation — use measures for that) |
| `time` | Date/datetime fields — enables `granularity` in queries (day, month, year, etc.) |
| `boolean` | True/false flags |

### Querying a cube from the reports service

Use `cubeData()` in `cube.ts` for simple cases or `cubeLoad()` for the full response:

```typescript
import { cubeData } from './cube.js'

// In an endpoint:
const rows = await cubeData({
  measures:   ['Claims.count', 'Claims.total_amount'],
  dimensions: ['Claims.branch'],
  order:      { 'Claims.total_amount': 'desc' },
  limit:      20,
})
// rows = [{ 'Claims.branch': 'NBI', 'Claims.count': '142', 'Claims.total_amount': '8700000' }, ...]
```

Note: Cube returns all values as strings (including numbers) — cast with `Number()` before arithmetic.

### Time dimension queries

```typescript
const rows = await cubeData({
  measures: ['Policies.count'],
  timeDimensions: [{
    dimension:   'Policies.wef_date',
    granularity: 'month',
    dateRange:   'last 12 months',
  }],
})
// rows = [{ 'Policies.wef_date.month': '2025-08-01T00:00:00.000', 'Policies.count': '736' }, ...]
```

---

## 16. API Reference

### Reports service endpoints

| Method | Path | Description | Response |
|---|---|---|---|
| `GET` | `/api/policies` | List of policies (200 rows) | `[{policy_no, status, currency, premium, wef, branch, product}]` |
| `GET` | `/api/quotations` | List of quotations (200 rows) | `[{id, quot_no, status, currency, premium, cover_from, agent}]` |
| `GET` | `/api/clients` | List of clients (200 rows) | `[{id, name, type, status, email, id_no, ...}]` |
| `GET` | `/api/clients/:id` | Full client detail by `clnt_code` | Single object with all columns, or `null` |
| `GET` | `/api/reports` | Transactional report metadata | `[{id, title, description, icon, category}]` |
| `GET` | `/api/reports/:id` | Execute a transactional report | `{title, description, columns, rows}` |
| `GET` | `/api/schema` | Column metadata for all adhoc tables | `{database: {table: [{name, type}]}}` |
| `POST` | `/api/adhoc` | Execute an adhoc query | `{columns, rows}` |
| `POST` | `/api/cube/load` | Proxy a Cube query | Full Cube response `{data, annotation, ...}` |
| `GET` | `/report/policy/*` | Rendered HTML policy report | Full HTML page |
| `GET` | `/report/quotation/:id` | Rendered HTML quotation report | Full HTML page |

### POST /api/adhoc — request body

```json
{
  "table":   "gib_marts.gin_policies_history",
  "fields": [
    { "col": "pol_policy_status", "agg": "none" },
    { "col": "pol_basic_premium", "agg": "sum" },
    { "col": "pol_basic_premium", "agg": "avg", "alias": "Avg_Premium" }
  ],
  "groupBy": ["pol_policy_status"],
  "filters": [
    { "col": "pol_brn_sht_desc", "op": "LIKE", "val": "NBI" }
  ],
  "limit": 100,
  "orderBy": "sum(`pol_basic_premium`) DESC"
}
```

**Aggregation values:** `sum`, `avg`, `count`, `count_distinct`, `max`, `min`, `none`

**Filter operators:** `=`, `!=`, `>`, `<`, `>=`, `<=`, `LIKE`, `NOT LIKE`

The SCD filter is always applied automatically. Maximum rows: 1000.

### POST /api/cube/load — request body

A standard Cube query object forwarded directly to the Cube REST API:

```json
{
  "measures":   ["Policies.count", "Policies.total_premium"],
  "dimensions": ["Policies.branch", "Policies.status"],
  "timeDimensions": [{
    "dimension":   "Policies.wef_date",
    "granularity": "month",
    "dateRange":   "last 12 months"
  }],
  "filters": [
    { "member": "Policies.status", "operator": "equals", "values": ["A"] }
  ],
  "order": { "Policies.total_premium": "desc" },
  "limit": 50
}
```

All fields are optional except at least one measure or dimension. See the [Cube query format docs](https://cube.dev/docs/product/apis-integrations/rest-api/query-format) for the full spec.

### Cube REST API (direct, dev mode only)

In development, Cube's own API is also accessible directly at `http://localhost:4000/cubejs-api/v1/load` without authentication. Use this for debugging — do not call it directly from production code.

---

## 17. Running the Service

### Full stack startup

All infrastructure (ClickHouse, Cube, Kafka, etc.) is managed by Docker Compose:

```bash
cd /home/ubuntu/turnkey/data-warehouse

# Start just ClickHouse and Cube (minimum for reports)
docker compose up -d clickhouse cube

# Start everything
docker compose up -d

# Stop everything
docker compose down
```

**Service ports:**

| Service | Port | UI / Access |
|---|---|---|
| ClickHouse | 8123 (HTTP), 9000 (native) | `http://localhost:8123/play` |
| Cube.dev | 4000 | `http://localhost:4000` (Playground) |
| Kafka UI | 8080 | `http://localhost:8080` |
| Pipeline UI | 3000 | `http://localhost:3000` |

### Reports service startup

The reports service runs as a standalone Node.js process (not in Docker):

```bash
cd /home/ubuntu/turnkey/reports-service

# Foreground (shows logs in terminal)
npx tsx server.ts

# Background
nohup npx tsx server.ts > /tmp/reports-server.log 2>&1 &

# View logs
tail -f /tmp/reports-server.log

# Stop
pkill -f "tsx server.ts"
```

Service runs on **port 5002**. Open `http://localhost:5002` in a browser.

ClickHouse must be running (`docker compose up -d clickhouse`) before starting the reports service. Cube can be started independently — if Cube is down, the `/api/cube/load` proxy returns a 502 error but all other endpoints continue working.

### Environment variables

All optional — the defaults work for the local dev setup:

| Variable | Default | Purpose |
|---|---|---|
| `CUBE_URL` | `http://localhost:4000` | URL the reports service uses to reach Cube |
| `CUBE_SECRET` | `gib-warehouse-dev-secret-2024` | Shared secret for signing Cube JWT tokens — must match `CUBEJS_API_SECRET` in docker-compose.yml |

### Package dependencies

| Package | Purpose |
|---|---|
| `express` | HTTP server and routing |
| `handlebars` | Server-side HTML templating for static reports |
| `@clickhouse/client` | ClickHouse HTTP client |
| `tsx` | TypeScript execution without a compile step |

No external JWT library is needed — `cube.ts` signs tokens using Node's built-in `crypto.createHmac`.
