import { Router } from 'express'
import { readFile, writeFile } from 'fs/promises'
import { existsSync } from 'fs'
import path from 'path'
import { spawn } from 'child_process'
import yaml from 'js-yaml'
import pg from 'pg'
import { cfg } from './config.js'
import { chQuery, chExec, applySqlFile } from './clickhouse.js'

const r = Router()
export default r

const pgPool = new pg.Pool({
  host: cfg.pgHost, port: cfg.pgPort,
  user: cfg.pgUser, password: cfg.pgPassword,
  database: cfg.pgDatabase,
})

// ── helpers ──────────────────────────────────────────────────────────────────

async function readSources(): Promise<object[]> {
  if (!existsSync(cfg.sourcesFile)) return []
  const raw = yaml.load(await readFile(cfg.sourcesFile, 'utf8')) as { sources?: object[] }
  return raw?.sources ?? []
}

async function writeSources(sources: object[]): Promise<void> {
  let existing: object = {}
  if (existsSync(cfg.sourcesFile)) {
    existing = yaml.load(await readFile(cfg.sourcesFile, 'utf8')) as object
  }
  await writeFile(cfg.sourcesFile, yaml.dump({ ...existing, sources }))
}

async function runProcess(cmd: string, args: string[], cwd: string, onLine?: (l: string) => void): Promise<string[]> {
  return new Promise((resolve) => {
    const lines: string[] = []
    const proc = spawn(cmd, args, { cwd, env: { ...process.env, RUNNING_IN_DOCKER: 'true' } })
    const handle = (d: Buffer) => {
      const newLines = d.toString().split('\n').filter(Boolean)
      lines.push(...newLines)
      newLines.forEach(l => onLine?.(l))
    }
    proc.stdout.on('data', handle)
    proc.stderr.on('data', handle)
    proc.on('close', () => resolve(lines))
  })
}

function startSSE(res: import('express').Response) {
  res.setHeader('Content-Type', 'text/event-stream')
  res.setHeader('Cache-Control', 'no-cache')
  res.setHeader('Connection', 'keep-alive')
  res.setHeader('X-Accel-Buffering', 'no')
  res.flushHeaders()
  const send = (line: string) => res.write(`data: ${JSON.stringify(line)}\n\n`)
  const done = () => { res.write('data: "__done__"\n\n'); res.end() }
  return { send, done }
}

// ── dbt auto-runner ───────────────────────────────────────────────────────────

const lastDbtRun  = new Map<string, number>()   // source_table → ts_ms of last dbt run
let   dbtRunning  = false
const safeDbtName = (s: string) => s.replace(/[^a-zA-Z0-9_]/g, '_')

async function autoDbt(sourceTables: string[], onLine?: (l: string) => void): Promise<void> {
  if (sourceTables.length === 0 || dbtRunning) return
  const models = sourceTables.flatMap(t => [`stg_${safeDbtName(t)}`, `${safeDbtName(t)}_history`])
  dbtRunning = true
  try {
    await runProcess('dbt', ['run', '--profiles-dir', '.', '--target', 'docker', '--select', ...models], cfg.dbtDir, onLine)
  } finally {
    dbtRunning = false
  }
}

async function cdcDbtWatch(): Promise<void> {
  if (dbtRunning) return
  try {
    const rawTables = await chQuery<[string][]>(
      "SELECT name FROM system.tables WHERE database = 'raw' AND engine LIKE '%MergeTree%'"
    )
    const changed: string[] = []
    for (const [table] of rawTables.data) {
      try {
        const rows = await chQuery<[string, number][]>(
          `SELECT source_table, toUInt64(max(ts_ms)) FROM raw.\`${table}\` WHERE source_table != '' GROUP BY source_table`
        )
        for (const [st, maxTs] of rows.data) {
          if (!st) continue
          const last = lastDbtRun.get(st) ?? 0
          if (maxTs > last) { changed.push(st); lastDbtRun.set(st, maxTs) }
        }
      } catch { /* empty table — skip */ }
    }
    if (changed.length > 0) {
      console.log(`[auto-dbt] New data detected in: ${changed.join(', ')} — running dbt…`)
      await autoDbt(changed, l => console.log(`[auto-dbt] ${l}`))
      console.log('[auto-dbt] Done')
    }
  } catch (e) {
    console.error('[auto-dbt] Watch error:', e)
  }
}

// Seed lastDbtRun with current max ts_ms so the first interval only catches genuinely new data
;(async () => {
  try {
    const rawTables = await chQuery<[string][]>(
      "SELECT name FROM system.tables WHERE database = 'raw' AND engine LIKE '%MergeTree%'"
    )
    for (const [table] of rawTables.data) {
      try {
        const rows = await chQuery<[string, number][]>(
          `SELECT source_table, toUInt64(max(ts_ms)) FROM raw.\`${table}\` WHERE source_table != '' GROUP BY source_table`
        )
        for (const [st, maxTs] of rows.data) { if (st) lastDbtRun.set(st, maxTs) }
      } catch { /* skip */ }
    }
    console.log(`[auto-dbt] Initialized — watching ${lastDbtRun.size} table(s), checking every 1 min`)
  } catch (e) {
    console.error('[auto-dbt] Init error:', e)
  }
})()

setInterval(cdcDbtWatch, 60 * 1000)

// ── status ────────────────────────────────────────────────────────────────────

r.get('/status', async (_req, res) => {
  const [sourcesResp, connResp, topicsResp, rowsResp] = await Promise.allSettled([
    readSources(),
    fetch(`${cfg.debeziumUrl}/connectors?expand=status`).then(r => r.json()),
    chQuery('SELECT count() FROM system.tables WHERE engine = \'Kafka\' AND database = \'raw\''),
    chQuery(`
      SELECT sum(total_rows) FROM system.tables
      WHERE database NOT IN ('system','information_schema','INFORMATION_SCHEMA')
        AND engine NOT LIKE '%View%' AND engine != 'Kafka' AND engine LIKE '%MergeTree%'
    `),
  ])

  const sources = sourcesResp.status === 'fulfilled' ? sourcesResp.value : []
  const connectors = connResp.status === 'fulfilled' ? connResp.value as Record<string, unknown> : {}
  const running = Object.values(connectors).filter(
    (v: unknown) => (v as { status?: { connector?: { state?: string } } })?.status?.connector?.state === 'RUNNING'
  ).length
  const topicsData = topicsResp.status === 'fulfilled' ? topicsResp.value : null
  const topics = topicsData ? (topicsData.data[0] as unknown[])[0] : 0
  const rowsData = rowsResp.status === 'fulfilled' ? rowsResp.value : null
  const totalRows = rowsData ? ((rowsData.data[0] as unknown[])[0] ?? 0) : 0

  res.json({ sources: sources.length, connectors: { running, total: Object.keys(connectors).length }, topics, totalRows })
})

// ── sources ───────────────────────────────────────────────────────────────────

r.get('/sources', async (_req, res) => {
  res.json(await readSources())
})

r.post('/sources', async (req, res) => {
  const sources = await readSources() as Record<string, unknown>[]
  const { name } = req.body as { name: string }
  if (sources.find(s => s.name === name)) {
    return res.status(400).json({ error: `Source '${name}' already exists` })
  }
  sources.push(req.body)
  await writeSources(sources)
  res.json(req.body)
})

r.put('/sources/:name', async (req, res) => {
  const sources = await readSources() as Record<string, unknown>[]
  const idx = sources.findIndex(s => s.name === req.params.name)
  if (idx === -1) { res.status(404).json({ error: 'Not found' }); return }
  sources[idx] = req.body
  await writeSources(sources)
  res.json(req.body)
})

r.delete('/sources/:name', async (req, res) => {
  const sources = (await readSources() as Record<string, unknown>[]).filter(s => s.name !== req.params.name)
  await writeSources(sources)
  res.json({ deleted: req.params.name })
})

r.post('/sources/:name/columns', async (req, res) => {
  const { schema, table } = req.body as { schema: string; table: string }
  const lines = await runProcess('python3', [path.join(cfg.workspace, 'generator/introspect_columns.py'), req.params.name, schema, table], cfg.workspace)
  try {
    res.json(JSON.parse(lines.join('')))
  } catch {
    res.status(500).json({ error: lines.join('') || 'Failed' })
  }
})

r.post('/sources/:name/inspect', async (req, res) => {
  const lines = await runProcess('python3', [path.join(cfg.workspace, 'generator/introspect.py'), req.params.name], cfg.workspace)
  const output = lines.join('')
  try {
    res.json(JSON.parse(output))
  } catch {
    res.status(500).json({ error: output || 'Inspection failed' })
  }
})

// ── deploy (per-source: generator + clickhouse + connectors) ─────────────────

r.post('/sources/:name/deploy', async (req, res) => {
  const sourceName = req.params.name
  const { send, done } = startSSE(res)

  // 1. Run generator for this source only
  send(`▶ Generating configuration for ${sourceName}…`)
  await runProcess('python3', [cfg.generator, '--source', sourceName], cfg.workspace, send)

  // 2. Drop Postgres replication slots only if this source is Postgres
  const sources = await readSources() as Record<string, unknown>[]
  const source  = sources.find(s => s.name === sourceName) as Record<string, unknown> | undefined
  if (source?.type === 'postgres') {
    send('▶ Dropping old replication slots…')
    try {
      const client = new pg.Client({ host: cfg.pgHost, port: cfg.pgPort, user: cfg.pgUser, password: cfg.pgPassword, database: cfg.pgDatabase })
      await client.connect()
      await client.query(`SELECT pg_drop_replication_slot(slot_name) FROM pg_replication_slots WHERE slot_name LIKE 'deb_${sourceName}_%'`)
      await client.end()
      send('  done')
    } catch (e) { send(`  warning: ${e}`) }
  }

  // 3. ClickHouse teardown for this source only
  send(`▶ Tearing down ClickHouse objects for ${sourceName}…`)
  const teardownFile = path.join(cfg.generatedDir, `clickhouse/teardown_${sourceName}.sql`)
  if (existsSync(teardownFile)) {
    const errs = await applySqlFile(teardownFile)
    errs.forEach(e => send(`  warning: ${e}`))
  }

  // 4. ClickHouse setup for this source only
  send(`▶ Setting up ClickHouse objects for ${sourceName}…`)
  const setupFile = path.join(cfg.generatedDir, `clickhouse/setup_${sourceName}.sql`)
  if (existsSync(setupFile)) {
    const errs = await applySqlFile(setupFile)
    errs.forEach(e => send(`  warning: ${e}`))
  }

  // 5. Truncate stale mart tables for this source
  send(`▶ Clearing stale mart data for ${sourceName}…`)
  try {
    const { readdir: rd2, readFile: rf2 } = await import('fs/promises')
    const debDir2   = path.join(cfg.generatedDir, 'debezium')
    const prefix2   = `connector_${sourceName}_`
    const connFiles = (await rd2(debDir2)).filter(f => f.startsWith(prefix2) && f.endsWith('.json'))
    const sourceTables = new Set<string>()
    for (const file of connFiles) {
      const conn = JSON.parse(await rf2(path.join(debDir2, file), 'utf8'))
      for (const entry of (conn.config['table.include.list'] ?? '').split(',')) {
        const t = entry.trim().split('.')[1]
        if (t) sourceTables.add(t)
      }
    }
    const safeName = (s: string) => s.replace(/[^a-zA-Z0-9_]/g, '_')
    let cleared = 0
    for (const t of sourceTables) {
      try {
        await chExec(`TRUNCATE TABLE IF EXISTS \`${sourceName.toLowerCase()}_marts\`.\`${safeName(t)}_history\``)
        cleared++
      } catch { /* table may not exist yet — skip */ }
    }
    send(`  cleared ${cleared} mart table(s)`)
  } catch (e) { send(`  warning: ${e}`) }

  // 6. Delete only this source's connectors
  send(`▶ Removing existing ${sourceName} connectors…`)
  try {
    const existing = await fetch(`${cfg.debeziumUrl}/connectors`).then(r => r.json()) as string[]
    const mine = existing.filter(n => n.startsWith(`connector_${sourceName}_`))
    await Promise.all(mine.map(n => fetch(`${cfg.debeziumUrl}/connectors/${n}`, { method: 'DELETE' })))
    send(`  removed: ${mine.join(', ') || 'none'}`)
  } catch (e) { send(`  warning: ${e}`) }

  // 7. Register this source's connectors
  send(`▶ Registering ${sourceName} connectors…`)
  const { readdir } = await import('fs/promises')
  const debDir = path.join(cfg.generatedDir, 'debezium')
  try {
    const prefix = `connector_${sourceName}_`
    const files  = (await readdir(debDir)).filter(f => f.startsWith(prefix) && f.endsWith('.json'))
    for (const file of files) {
      const config = JSON.parse(await readFile(path.join(debDir, file), 'utf8'))
      const resp   = await fetch(`${cfg.debeziumUrl}/connectors`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(config),
      })
      send(resp.status < 300 ? `  registered: ${file}` : `  failed ${file}: ${await resp.text()}`)
    }
  } catch (e) { send(`  error: ${e}`) }

  send(`✓ ${sourceName} deployed`)
  done()
})

// ── dbt ───────────────────────────────────────────────────────────────────────

r.post('/dbt/run', async (req, res) => {
  let models: string[] = req.body?.models ?? []
  const auto: boolean  = req.body?.auto ?? false

  if (auto) {
    const safeName = (s: string) => s.replace(/[^a-zA-Z0-9_]/g, '_')
    const rawTables = await chQuery<[string][]>(
      "SELECT name FROM system.tables WHERE database = 'raw' AND engine LIKE '%MergeTree%'"
    )
    const sourceTables = new Set<string>()
    for (const [table] of rawTables.data) {
      try {
        const rows = await chQuery<[string][]>(
          `SELECT DISTINCT source_table FROM raw.\`${table}\` WHERE source_table != ''`
        )
        rows.data.forEach(([t]) => { if (t) sourceTables.add(t) })
      } catch { /* empty table — skip */ }
    }
    models = [...sourceTables].flatMap(t => [`stg_${safeName(t)}`, `${safeName(t)}_history`])
  }

  const selectArgs = models.length ? ['--select', ...models] : []
  const { send, done } = startSSE(res)
  if (auto) send(`▶ Running dbt for ${Math.round(models.length / 2)} loaded tables…`)
  await runProcess('dbt', ['run', '--profiles-dir', '.', '--target', 'docker', ...selectArgs], cfg.dbtDir, send)
  done()
})

// ── bulk load ─────────────────────────────────────────────────────────────────

r.get('/sources/:name/loadable-tables', async (req, res) => {
  const debDir = path.join(cfg.generatedDir, 'debezium')
  const { readdir, readFile } = await import('fs/promises')
  try {
    const prefix = `connector_${req.params.name}_`
    const files = (await readdir(debDir)).filter(f => f.startsWith(prefix) && f.endsWith('.json'))
    const rows: object[] = []
    for (const file of files) {
      const json = JSON.parse(await readFile(path.join(debDir, file), 'utf8'))
      const connCfg = json.config as Record<string, string>
      // "connector_GIB_tq_gis_high" → last segment = "high"
      const nameParts: string[] = json.name.split('_')
      const volClass = nameParts[nameParts.length - 1]
      const chTable  = 'raw.' + connCfg['topic.prefix'].slice(4) // strip "raw_"
      for (const entry of (connCfg['table.include.list'] ?? '').split(',')) {
        const e = entry.trim()
        if (!e.includes('.')) continue
        const [schema, table] = e.split('.', 2)
        rows.push({ schema, table, vol_class: volClass, ch_table: chTable })
      }
    }
    res.json(rows)
  } catch (e) {
    res.status(500).json({ error: String(e) })
  }
})

r.post('/sources/:name/bulk-load', async (req, res) => {
  const tables: string[]  = req.body?.tables ?? []
  const reset: boolean    = req.body?.reset  ?? false
  const tableArgs  = tables.length ? ['--tables', tables.join(',')]  : []
  const resetArgs  = reset          ? ['--reset']                    : []
  const { send, done } = startSSE(res)
  send(`▶ Bulk-loading ${tables.length || 'all'} tables from ${req.params.name}${reset ? ' (reset)' : ''}…`)

  const lines = await runProcess(
    'python3',
    [path.join(cfg.workspace, 'generator/bulk_load.py'), req.params.name,
     '--workers', '8', ...tableArgs, ...resetArgs],
    cfg.workspace,
    send
  )

  // Parse which schema.table keys loaded successfully with at least 1 row
  const loadedKeys: string[] = []
  for (const line of lines) {
    const m = line.match(/✓\s+(\S+\.\S+):\s*([\d,]+)\s*rows/)
    if (m && parseInt(m[2].replace(/,/g, ''), 10) > 0) loadedKeys.push(m[1])
  }

  if (loadedKeys.length > 0) {
    const tableNames = loadedKeys.map(k => k.split('.')[1])
    // Stamp these tables so the background watcher doesn't re-run dbt immediately
    const now = Date.now()
    tableNames.forEach(t => lastDbtRun.set(t, now))

    send(`▶ Running dbt for ${loadedKeys.length} loaded table(s)…`)
    await autoDbt(tableNames, send)
    // Emit per-table markers so the UI can update dbt status per row
    loadedKeys.forEach(k => send(`__dbt_ok__ ${k}`))
  }

  done()
})

// ── connectors ────────────────────────────────────────────────────────────────

r.get('/connectors', async (_req, res) => {
  try {
    const resp = await fetch(`${cfg.debeziumUrl}/connectors?expand=status&expand=info`)
    res.json(await resp.json())
  } catch {
    res.json({})
  }
})

r.post('/connectors/:name/restart', async (req, res) => {
  try {
    const resp = await fetch(`${cfg.debeziumUrl}/connectors/${req.params.name}/restart`, { method: 'POST' })
    res.json({ ok: resp.status < 300 })
  } catch {
    res.status(503).json({ ok: false, error: 'Debezium unreachable' })
  }
})

r.delete('/connectors/:name', async (req, res) => {
  try {
    const resp = await fetch(`${cfg.debeziumUrl}/connectors/${req.params.name}`, { method: 'DELETE' })
    res.json({ ok: resp.status < 300 })
  } catch {
    res.status(503).json({ ok: false, error: 'Debezium unreachable' })
  }
})

// ── tables ────────────────────────────────────────────────────────────────────

r.get('/tables', async (_req, res) => {
  const result = await chQuery<[string, string, string, number, number, string][]>(`
    SELECT database, name, engine, total_rows, total_bytes, formatReadableSize(total_bytes)
    FROM system.tables
    WHERE database NOT IN ('system','information_schema','INFORMATION_SCHEMA')
      AND engine NOT LIKE '%View%' AND engine != 'Kafka'
    ORDER BY database, name
  `)
  res.json(result.data.map(([database, name, engine, rows, bytes, size]) => ({ database, name, engine, rows: rows ?? 0, bytes: bytes ?? 0, size })))
})

r.get('/tables/:database/:table/preview', async (req, res) => {
  const { database, table } = req.params
  const { column, value } = req.query as Record<string, string>

  let where = ''
  if (column && value !== undefined && value !== '') {
    // Validate column exists in this table before using it in the query
    const colCheck = await chQuery<[string][]>(
      `SELECT name FROM system.columns WHERE database = '${database}' AND table = '${table}' AND name = '${column.replace(/'/g, "''")}'`
    )
    if (colCheck.data.length > 0) {
      const escaped = value.replace(/'/g, "''")
      where = `WHERE toString(\`${column}\`) ILIKE '%${escaped}%'`
    }
  }

  const result = await chQuery(`SELECT * FROM \`${database}\`.\`${table}\` ${where} LIMIT 200`)
  res.json({ columns: result.meta.map(m => m.name), rows: result.data })
})

// ── topics ────────────────────────────────────────────────────────────────────

r.get('/topics', async (_req, res) => {
  const result = await chQuery<[string, string, string][]>(`
    SELECT database, name, engine_full FROM system.tables
    WHERE database = 'raw' AND engine = 'Kafka' ORDER BY name
  `)
  res.json(result.data.map(([_db, name, engineFull]) => {
    const parts = engineFull.replace(/^Kafka\(/, '').replace(/\)$/, '').split(',').map(s => s.trim().replace(/^'|'$/g, ''))
    return { table: name, topic: parts[1] ?? '?', consumerGroup: parts[2] ?? '?' }
  }))
})

// ── recent events ─────────────────────────────────────────────────────────────

r.get('/events/recent', async (_req, res) => {
  const tables = await chQuery<[string, string][]>(
    "SELECT database, name FROM system.tables WHERE database = 'raw' AND engine LIKE '%MergeTree%' ORDER BY name"
  )
  const all: unknown[] = []
  for (const [db, table] of tables.data) {
    try {
      const r = await chQuery(`SELECT source_table, op, ts_ms, after_data FROM ${db}.${table} ORDER BY ts_ms DESC LIMIT 10`)
      for (const [sourceTable, op, tsMs, afterData] of r.data as [string, string, number, string][]) {
        all.push({ landingTable: table, sourceTable, op, tsMs, preview: (afterData ?? '').slice(0, 120) })
      }
    } catch { /* table may be empty */ }
  }
  (all as { tsMs: number }[]).sort((a, b) => b.tsMs - a.tsMs)
  res.json(all.slice(0, 50))
})

// ── sql query ─────────────────────────────────────────────────────────────────

r.post('/query', async (req, res) => {
  const sql: string = req.body?.sql ?? ''
  if (!sql.trim()) return res.status(400).json({ error: 'No query provided' })
  try {
    const result = await chQuery(sql.trim())
    res.json({
      columns: result.meta.map((m: { name: string }) => m.name),
      rows:    result.data,
      rows_read: (result as unknown as { rows_read?: number }).rows_read,
    })
  } catch (e) {
    res.status(400).json({ error: String(e) })
  }
})

// ── insurance policies — CDC demo ─────────────────────────────────────────────

const MART_SQL = `
  SELECT policy_id, client_id, status, premium,
         toString(toDate(toUInt32OrZero(effective_date)))                    AS effective_date,
         toString(toDateTime(toUInt64OrZero(created_at) / 1000))            AS created_at,
         toUInt64(toUnixTimestamp(valid_from)) * 1000                        AS ts_ms
  FROM insurance_marts.policies_history
  WHERE NOT is_deleted AND valid_to = '2099-12-31 23:59:59'
  ORDER BY policy_id
`

r.get('/policies', async (_req, res) => {
  try {
    const result = await chQuery<[string, string, string, number, string, string, number][]>(MART_SQL)
    if (result.data.length > 0) {
      const rows = result.data.map(([policy_id, client_id, status, premium, effective_date, created_at, ts_ms]) => ({
        policy_id: Number(policy_id), client_id: Number(client_id), status, premium, effective_date, created_at, ts_ms: Number(ts_ms)
      }))
      return res.json({ source: 'mart', rows })
    }
  } catch { /* mart not seeded yet */ }
  const { rows } = await pgPool.query('SELECT * FROM policies ORDER BY policy_id')
  res.json({ source: 'postgres', rows })
})

r.put('/policies/:id', async (req, res) => {
  const id = parseInt(req.params.id)
  if (isNaN(id)) return res.status(400).json({ error: 'Invalid id' })
  const { client_id, status, premium, effective_date, created_at } = req.body as Record<string, unknown>
  await pgPool.query(
    'UPDATE policies SET client_id=$1, status=$2, premium=$3, effective_date=$4, created_at=$5 WHERE policy_id=$6',
    [client_id, status, premium, effective_date, created_at, id]
  )
  res.json({ ok: true })
})

r.get('/policies/:id/version', async (req, res) => {
  const id = parseInt(req.params.id)
  if (isNaN(id)) return res.status(400).json({ error: 'Invalid id' })
  try {
    const result = await chQuery<[number, string, string, number][]>(`
      SELECT policy_id, status,
             toString(toDate(toUInt32OrZero(effective_date))),
             toUInt64(toUnixTimestamp(valid_from)) * 1000
      FROM insurance_marts.policies_history
      WHERE policy_id = ${id} AND NOT is_deleted AND valid_to = '2099-12-31 23:59:59'
      LIMIT 1
    `)
    if (result.data.length > 0) {
      const [, status, effective_date, ts_ms] = result.data[0]
      return res.json({ found: true, ts_ms: Number(ts_ms), status, effective_date })
    }
  } catch { /* mart not ready */ }
  res.json({ found: false, ts_ms: 0 })
})
