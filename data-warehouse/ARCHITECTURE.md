# Pipeline Architecture

## Purpose

This pipeline exists to answer one question continuously: **"what changed, and what does everything look like now — and at any point in the past?"**

It watches a set of operational databases for changes (an insert, an update, a delete — anything written by the applications that own those databases), captures each change as it happens, and moves it into a central warehouse. Once there, the data is cleaned up into a usable shape and kept as a complete history, not just a current snapshot — so both "what is true right now" and "what was true last Tuesday" are answerable.

This document describes the pipeline itself: what it's built from, how data moves through it end to end, and how to read data back out of it. It intentionally does not describe any specific database, application, or dashboard built on top of it — those are consumers of the pipeline, not the pipeline.

---

## Key concepts, in plain terms

| Term | Meaning here |
|---|---|
| **CDC** (change data capture) | Watching a database's own internal change log (rather than querying it repeatedly) to detect every insert/update/delete as it happens |
| **Source database** | An operational database the pipeline watches — an application's live database, not something the pipeline owns |
| **Change event** | One captured insert, update, or delete, carrying both the new row values and (for updates/deletes) the previous values |
| **Landing table** | Where a source's raw change events first arrive in the warehouse, one row per event, unmodified |
| **Full history table** | A table that keeps every version of every row that ever existed, each tagged with the time range it was valid for — nothing is overwritten or deleted |

---

## 1. High-level architecture

```
  Source database
  (one per system being watched)
        │
        │  reads the database's own change log — no repeated querying
        ▼
  Change capture
  (turns each committed insert/update/delete into a structured event)
        │
        ▼
  Message bus
  (durable, ordered queue — decouples capture from the warehouse)
        │
        ▼
  ─────────────────────────  Warehouse  ─────────────────────────
        │
        ▼
  Landing tables            one row per change event, exactly as captured
        │
        ▼
  Typed views                same events, parsed into typed columns
        │
        ▼
  History tables            every version of every row, each tagged with
                             the time range it was valid for
  ─────────────────────────────────────────────────────────────
```

Every change flows through the same four stages, regardless of which source database it came from: **capture → transport → land → refine**. Nothing is ever mutated in place — each stage only ever adds new data; nothing gets overwritten or deleted.

---

## 2. Component walkthrough

### Source databases
Each source is a live operational database belonging to some application — it is not modified or owned by the pipeline in any way. The pipeline only reads from it, and only reads its internal change log rather than issuing repeated `SELECT` queries against it, so watching for changes adds effectively no load to the source system beyond enabling that change log in the first place.

Different database engines expose their change log differently — some via a write-ahead log designed for replication, others via a dedicated log-mining feature — but the pipeline treats this as an implementation detail of the capture stage, not something a downstream consumer needs to know about.

### Change capture
A dedicated capture process attaches to each source database's change log and turns every committed insert, update, and delete into a structured **change event**: which table it happened in, what kind of change it was, the new row values, and (for updates and deletes) the previous row values. Each source is broken into one or more capture processes, grouped by how frequently their tables change — high-write tables are isolated from low-write and reference tables so that a burst of activity in one group doesn't create backlog for another.

Capture is designed to be resumable: if a capture process restarts, it picks up exactly where it left off rather than re-reading everything from the beginning. If a source has a very large number of tables under a single capture process, there is a real one-time cost to that resumption — the process re-validates its configuration against every table it's responsible for before it starts streaming again, which can take from seconds to several minutes depending on how many tables are involved. This is expected behavior, not a hang.

### Message bus
Between capture and the warehouse sits a durable, ordered message queue. Change events are published here as soon as they're captured, and the warehouse consumes them independently — so a slow or temporarily unavailable warehouse never causes captured changes to be lost, and a burst of source activity is absorbed by the queue rather than overwhelming the warehouse directly.

Each group of tables (from the capture stage) has its own stream on the bus, keeping unrelated tables' change events from competing with each other.

### Warehouse — landing tables
The warehouse continuously consumes every stream from the message bus and writes each change event, unmodified, as a single row in that source's landing table. This is the least processed, lowest-latency copy of the data in the entire pipeline: a landing table row exists moments after the original change was committed in the source database, before any parsing, typing, or cleanup has happened.

Landing tables are **append-only** — nothing is ever updated or deleted here, only added. Each row carries: which table the event came from, what kind of change it was, when it happened, and the row's data (both the new values and, where relevant, the previous values) as a raw structured payload.

### Warehouse — typed views
A layer of views sits directly on top of the landing tables, one view per source table. Each view does the same job: pick out only the events belonging to its table, and parse the raw payload into properly typed columns (numbers as numbers, dates as dates, and so on) instead of leaving everything as an untyped blob. These views do no aggregation and hold no history of their own — they are a live, always-current lens onto the landing tables.

### Warehouse — history tables
The final stage folds each typed view into a table that keeps **every version of every row that ever existed**, not just the current one. Every row is tagged with the time range it was valid for — the moment it became true, and the moment it stopped being true (open-ended if it's still current). This makes both "what does this record look like right now" and "what did this record look like at some point in the past" answerable with a plain filter on that time range, rather than needing any separate audit log or snapshot mechanism.

This is the layer most consumers should read from: it's typed, it's deduplicated, and it carries full history without requiring the reader to reconstruct it themselves.

### Refinement engine
The typed views and history tables are not hand-written per table — they are produced by a general-purpose data transformation engine running standard, unmodified transformation logic (view definitions and table-building queries expressed as ordinary SQL, materialized on a dependency graph). Nothing about this stage is custom-built beyond the SQL itself; the sophistication in this pipeline lives entirely in *how the SQL gets generated* and *when it gets run* (see below), not in the transformation engine.

---

## 3. How a new source gets onboarded

Onboarding a source is mechanical, not manual, and follows the same steps regardless of what kind of database it is:

1. **Declare it once** — connection details and which tables/schemas to watch, in a single configuration entry.
2. **Generate everything from that declaration** — a generator process connects to the source, inspects its actual tables, columns, and primary keys, and produces, per table: a capture-process configuration, the warehouse setup needed for its landing table, and both refinement-engine models (typed view + history table).
3. **Apply the generated output** — this registers the capture processes and creates the warehouse objects. From this point the source is live: changes start flowing end to end.
4. **Refinement runs on demand, not on a fixed schedule** — a background process watches the landing tables for genuinely new data and triggers the refinement engine only for the tables that actually changed, rather than rebuilding everything on a timer.

Because everything downstream of the initial declaration is generated, none of it should be hand-edited — any manual change to a generated model or configuration is overwritten the next time that source is regenerated. The one thing that should be edited by hand is the generator itself, when the *pattern* used to produce these models needs to change (for every source, going forward), not any single generated file.

---

## 4. Reading data back out

There are three ways to retrieve data from this pipeline, trading off latency against how much work has already been done for you:

### 1. Read from a history table (recommended default)
Already typed, already deduplicated, already carries full history. To get only the current state of each row, filter to the row versions whose validity window is still open. To get a point-in-time view, filter to the row versions whose validity window covers the timestamp you care about. This is the right choice for anything that needs "what is true now" or "what was true at time T" and can tolerate the data being however fresh the refinement engine's demand-driven schedule has made it (typically seconds to low minutes behind the source, not real-time).

### 2. Read from a landing table directly, for the lowest latency
Landing table rows exist before any refinement has run, so this is the fastest way to detect that *something* changed — useful for "notify me the moment a change lands" rather than "give me the current typed state." Two things matter here:
- Filter and sort by the event's captured timestamp to find recent changes efficiently.
- Avoid reading the full raw payload column in the same query if you're polling frequently. Landing tables are physically sorted by table name first and timestamp second, not timestamp alone — so a query that filters or sorts by timestamp while also selecting the raw payload column forces the warehouse to decompress that column across nearly the entire table, regardless of how small a result set you asked for (measured at roughly one to two seconds per table in this pipeline's current data volumes, versus tens of milliseconds for the same query without the payload column). The efficient pattern is to detect *that* something changed cheaply first, and only fetch the actual row content in a second, targeted lookup once you know which specific row you need.

### 3. Consume the message bus directly
The lowest possible latency and the least processed form of the data — you see each change event before the warehouse has done anything with it at all. This requires understanding the capture process's event format directly, and knowing which stream a given table's events are published on. It also means taking on responsibility for anything the refinement engine would otherwise have handled — deduplication, typing, and any inconsistency in how different ingestion paths represent the same field (for example, a source that has both live-captured and separately bulk-loaded history may represent field names with different casing between the two). This path suits a consumer sophisticated enough to build and maintain its own materialization; it is not a reasonable default for a typical new application.

**Whichever path is used:** there is currently no authentication anywhere in this pipeline — every read path above assumes it is being accessed from a trusted network. That needs to be addressed before any consumer outside that trust boundary connects.

---

## 5. Operational characteristics and current limitations

- **End-to-end latency is seconds, not milliseconds.** Change capture and message bus delivery are fast, but the refinement stage runs on a demand-driven schedule (checking for new data on a short interval, not continuously), so the history-table view of a change lags slightly behind the landing-table view of the same change.
- **Onboarding is uneven across sources today.** A source can have its capture process fully running — change events landing correctly — before its refinement models have ever been run, meaning typed views and history tables may not exist yet even though raw data is already flowing.
- **A capture process can, in rare cases, encounter a change event it can't structurally reconcile** (a schema-mismatch condition inside the transformation step that reformats each event before publishing), which stops that specific capture process until it's restarted. This has been observed intermittently on at least one low-priority table group and has not yet been root-caused; it does not affect other table groups' capture processes.
- **Sources with very large schemas incur a real restart cost.** A capture process responsible for thousands of tables re-validates its own configuration against every one of them before resuming streaming after any restart — this can take several minutes and should not be mistaken for a stuck process.
