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
// .toLowerCase(): source_table values read back from ClickHouse reflect
// whatever case the ingestion path wrote (Debezium's Oracle CDC preserves the
// DB's native uppercase identifiers), but our dbt model files are always
// named using the generator's lowercase-normalized table names — comparing
// the two case-sensitively means Oracle-sourced tables never match.
const safeDbtName = (s: string) => s.toLowerCase().replace(/[^a-zA-Z0-9_]/g, '_')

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
    console.log(`[auto-dbt] Initialized — watching ${lastDbtRun.size} table(s), checking every 10s`)
  } catch (e) {
    console.error('[auto-dbt] Init error:', e)
  }
})()

setInterval(cdcDbtWatch, 10 * 1000)

// ── tenant lifecycle watcher ──────────────────────────────────────────────────
// Same shape as cdcDbtWatch/pollLiveChanges above: poll a cheap signal on an
// interval, diff against in-memory state, act only on deltas. Add more entries
// to TENANT_GROUPS to onboard additional entity types — no other code changes
// needed, since each entry drives generate.py's --tenant-group/--list-tenants
// generically by entity name.

const TENANT_GROUPS: Array<{ entity: string; schemas: string }> = [
  { entity: 'GENERAL_INSURANCE', schemas: 'TQ_GIS' },
]

const knownTenantsByEntity = new Map<string, Set<string>>()
let tenantWatchRunning = false

// Returns null (not []) on a registry-unreachable error, so the watcher can
// skip this tick rather than mistake "registry down" for "zero tenants" and
// wrongly treat every previously-known tenant as having disappeared.
async function listTenantIds(entity: string, schemas: string): Promise<string[] | null> {
  const lines = await runProcess('python3', [cfg.generator, '--list-tenants', entity, '--schemas', schemas], cfg.workspace)
  const errorLine = lines.find(l => l.startsWith('ERROR:'))
  if (errorLine) {
    console.error(`[tenant-watch] ${entity}: ${errorLine}`)
    return null
  }
  const jsonLine = lines.find(l => l.trim().startsWith('['))
  return jsonLine ? JSON.parse(jsonLine) : []
}

// Reuses the existing per-source deploy route rather than reimplementing its
// ClickHouse-setup + connector-registration steps here.
async function onboardNewTenant(entity: string, tenantId: string): Promise<void> {
  const sourceName = `${entity}__${tenantId.replace(/[^a-zA-Z0-9_]/g, '_')}`
  try {
    const res = await fetch(`http://localhost:${cfg.port}/api/sources/${sourceName}/deploy`, { method: 'POST' })
    if (!res.ok) throw new Error(`HTTP ${res.status}`)
    await res.text()   // drain the SSE body so the connection closes cleanly
    console.log(`[tenant-watch] deployed ${sourceName}`)
  } catch (e) {
    console.error(`[tenant-watch] deploy failed for ${sourceName}:`, e)
  }
}

async function tenantWatch(): Promise<void> {
  if (tenantWatchRunning) return
  tenantWatchRunning = true
  try {
    for (const { entity, schemas } of TENANT_GROUPS) {
      const current = await listTenantIds(entity, schemas)
      if (current === null) continue   // registry unreachable this tick — retry next tick
      const known = knownTenantsByEntity.get(entity) ?? new Set<string>()
      const added = current.filter(t => !known.has(t))
      if (added.length > 0) {
        console.log(`[tenant-watch] new tenant(s) for ${entity}: ${added.join(', ')}`)
        await runProcess('python3', [cfg.generator, '--tenant-group', entity, '--schemas', schemas], cfg.workspace,
          l => console.log(`[tenant-watch] ${l}`))
        for (const tenantId of added) await onboardNewTenant(entity, tenantId)
      }
      // Tenants that disappeared: log only, no automatic teardown — avoid
      // destroying a tenant's landed history on a transient registry blip.
      for (const t of known) {
        if (!current.includes(t)) console.log(`[tenant-watch] ${entity} tenant ${t} no longer listed — leaving its data untouched`)
      }
      knownTenantsByEntity.set(entity, new Set(current))
    }
  } finally {
    tenantWatchRunning = false
  }
}

// Seed known tenants at startup so the first tick doesn't treat every existing tenant as "new"
;(async () => {
  for (const { entity, schemas } of TENANT_GROUPS) {
    const current = await listTenantIds(entity, schemas)
    if (current) {
      knownTenantsByEntity.set(entity, new Set(current))
      console.log(`[tenant-watch] Initialized — watching ${current.length} tenant(s) for ${entity}`)
    } else {
      console.log(`[tenant-watch] Initial registry check for ${entity} failed — will retry on next tick`)
    }
  }
})()

// Tenant provisioning isn't CDC-latency-sensitive — a 5 minute interval is plenty.
setInterval(tenantWatch, 5 * 60 * 1000)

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
  // Kafka Connect models connector state and task state independently — a
  // connector can stay "RUNNING" (the coordinator/config is alive) even
  // after its actual task has crashed and shows "FAILED" (no data is
  // moving). Counting connector.state alone reports a crashed connector as
  // running.
  type ConnStatus = { status?: { connector?: { state?: string }; tasks?: Array<{ state?: string }> } }
  const running = Object.values(connectors).filter((v: unknown) => {
    const c = v as ConnStatus
    const tasks = c.status?.tasks ?? []
    return c.status?.connector?.state === 'RUNNING' && tasks.length > 0 && tasks.every(t => t.state === 'RUNNING')
  }).length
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

// Test connectivity to a source's DB without persisting it to sources.yml.
r.post('/sources/test', async (req, res) => {
  const source = req.body as Record<string, unknown>
  if (!source?.type || !source?.host) {
    return res.status(400).json({ ok: false, error: 'Missing type or host' })
  }

  const scriptPath = path.join(cfg.workspace, 'generator/test_connection.py')
  const result = await new Promise<{ ok: boolean; error?: string }>((resolve) => {
    let settled = false
    const settle = (v: { ok: boolean; error?: string }) => { if (!settled) { settled = true; resolve(v) } }

    const proc = spawn('python3', [scriptPath], { cwd: cfg.workspace })
    let out = ''
    const timer = setTimeout(() => {
      proc.kill()
      settle({ ok: false, error: 'Connection attempt timed out after 10s' })
    }, 10000)

    proc.stdout.on('data', d => { out += d.toString() })
    proc.stderr.on('data', d => { out += d.toString() })
    proc.on('close', () => {
      clearTimeout(timer)
      try { settle(JSON.parse(out.trim())) }
      catch { settle({ ok: false, error: out.trim() || 'Unknown error' }) }
    })

    proc.stdin.write(JSON.stringify(source))
    proc.stdin.end()
  })

  res.json(result)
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
  const output = lines.join('')
  let parsed: unknown
  try {
    parsed = JSON.parse(output)
  } catch {
    return res.status(500).json({ error: output || 'Failed' })
  }
  if (parsed && typeof parsed === 'object' && !Array.isArray(parsed) && 'error' in parsed) {
    return res.status(502).json(parsed)
  }
  res.json(parsed)
})

r.post('/sources/:name/inspect', async (req, res) => {
  const lines = await runProcess('python3', [path.join(cfg.workspace, 'generator/introspect.py'), req.params.name], cfg.workspace)
  const output = lines.join('')
  let parsed: unknown
  try {
    parsed = JSON.parse(output)
  } catch {
    return res.status(500).json({ error: output || 'Inspection failed' })
  }
  if (parsed && typeof parsed === 'object' && !Array.isArray(parsed) && 'error' in parsed) {
    return res.status(502).json(parsed)
  }
  res.json(parsed)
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
    const safeName = (s: string) => s.toLowerCase().replace(/[^a-zA-Z0-9_]/g, '_')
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
    // See safeDbtName's comment above for why .toLowerCase() matters here.
    const safeName = (s: string) => s.toLowerCase().replace(/[^a-zA-Z0-9_]/g, '_')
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
  res.json(await fetchRecentEvents(50))
})

// ── live change feed (SSE) ────────────────────────────────────────────────────
// Single shared poller broadcasts to every connected client, rather than each
// client polling ClickHouse independently — keeps this cheap regardless of how
// many browser tabs have the dashboard open.

interface LiveChangeEvent {
  source: string
  landingTable: string
  sourceTable: string
  op: string
  tsMs: number
  preview: string
  tenantId?: string
  tenantName?: string
}

interface SourceMeta { name: string; tenant_id?: string; tenant_name?: string }

// Cheap, short-lived cache — sources.yml changes rarely (only on source
// add/edit/tenant-onboard), so re-reading it on every single event isn't
// worth it, but a long cache would show stale tenant tags after an edit.
let sourceMetaCache: SourceMeta[] = []
let sourceMetaCacheAt = 0

async function getSourceMeta(): Promise<SourceMeta[]> {
  if (Date.now() - sourceMetaCacheAt < 5000) return sourceMetaCache
  const sources = await readSources() as Array<Record<string, unknown>>
  sourceMetaCache = sources.map(s => ({
    name: String(s.name),
    tenant_id: s.tenant_id ? String(s.tenant_id) : undefined,
    tenant_name: s.tenant_name ? String(s.tenant_name) : undefined,
  }))
  sourceMetaCacheAt = Date.now()
  return sourceMetaCache
}

// Landing table names are `${sourceName}_${schema}_${volumeClass}` — sourceName
// itself can contain underscores (e.g. a tenant-onboarded "GENERAL_INSURANCE__acme"),
// so naively splitting on the first "_" breaks for those. Matching against the
// known source list and picking the longest matching prefix handles both the
// simple static sources (insurance/GIB/COP) and underscore-containing ones.
function resolveSource(landingTable: string, sourceMeta: SourceMeta[]): { source: string; tenantId?: string; tenantName?: string } {
  let best: SourceMeta | null = null
  for (const s of sourceMeta) {
    if (landingTable === s.name || landingTable.startsWith(s.name + '_')) {
      if (!best || s.name.length > best.name.length) best = s
    }
  }
  if (best) return { source: best.name, tenantId: best.tenant_id, tenantName: best.tenant_name }
  return { source: landingTable.split('_')[0] } // fallback if sources.yml is unreadable
}

// Table names only ever contain [A-Za-z0-9_] in practice — validating against
// that before interpolating into SQL closes off injection via the client-supplied
// ?exclude= query param, rather than relying on escaping alone.
const SAFE_TABLE_NAME = /^[A-Za-z0-9_]+$/

function buildExcludeClause(excludeTables: Set<string>): string {
  const safe = [...excludeTables].filter(t => SAFE_TABLE_NAME.test(t))
  if (safe.length === 0) return ''
  return `AND lower(source_table) NOT IN (${safe.map(t => `'${t.toLowerCase()}'`).join(',')})`
}

async function fetchRecentEvents(limit: number, excludeTables: Set<string> = new Set()): Promise<LiveChangeEvent[]> {
  const tables = await chQuery<[string, string][]>(
    "SELECT database, name FROM system.tables WHERE database = 'raw' AND engine LIKE '%MergeTree%' ORDER BY name"
  )
  // Excluding noisy tables (e.g. a workflow engine's internal log table) at the
  // SQL level, not just client-side, matters here: this query takes the top N
  // most-recent rows per landing table. If one source_table writes far more
  // often than everything else sharing its landing table, it can fill the
  // entire LIMIT on its own — filtering it out only in the browser then leaves
  // an empty-looking feed on every fresh page load until other, rarer tables'
  // events happen to arrive live.
  const excludeClause = buildExcludeClause(excludeTables)
  const sourceMeta = await getSourceMeta()
  // Deliberately omit after_data — see the comment in pollLiveChanges. Same cost applies here,
  // and EventSource auto-reconnects on any hiccup, which would re-trigger this on every retry.
  const perTable = await Promise.all(tables.data.map(async ([db, table]) => {
    try {
      const res = await chQuery(`SELECT source_table, op, ts_ms FROM ${db}.\`${table}\` WHERE 1=1 ${excludeClause} ORDER BY ts_ms DESC LIMIT ${limit}`)
      const { source, tenantId, tenantName } = resolveSource(table, sourceMeta)
      return (res.data as [string, string, number][]).map(([sourceTable, op, tsMs]) =>
        ({ source, landingTable: table, sourceTable, op, tsMs, preview: '', tenantId, tenantName }))
    } catch {
      return [] // table may be empty
    }
  }))
  const all = perTable.flat()
  all.sort((a, b) => b.tsMs - a.tsMs)
  return all.slice(0, limit)
}

const liveClients = new Set<import('express').Response>()
// Only broadcast changes newer than server-start time — history is sent separately on connect.
let liveSinceTs = Date.now()

let pollInFlight = false

async function pollLiveChanges(): Promise<void> {
  if (liveClients.size === 0 || pollInFlight) return
  pollInFlight = true
  try {
    const tables = await chQuery<[string, string][]>(
      "SELECT database, name FROM system.tables WHERE database = 'raw' AND engine LIKE '%MergeTree%'"
    )
    // Deliberately omit after_data here: these raw tables are ORDER BY (source_table, ts_ms),
    // so ts_ms isn't the leading sort key — any query touching after_data while filtering/sorting
    // by ts_ms forces ClickHouse to decompress that column across effectively the whole table
    // (~1-1.7s per table, confirmed independent of LIMIT). Without it this is a ~10ms scan of a
    // small integer column, which is what keeps a 2s poll interval safe across 9+ tables.
    const sourceMeta = await getSourceMeta()
    const perTable = await Promise.all(tables.data.map(async ([db, table]) => {
      try {
        const res = await chQuery(
          `SELECT source_table, op, ts_ms FROM ${db}.\`${table}\` WHERE ts_ms > ${liveSinceTs} ORDER BY ts_ms ASC LIMIT 500`
        )
        const { source, tenantId, tenantName } = resolveSource(table, sourceMeta)
        return (res.data as [string, string, number][]).map(([sourceTable, op, tsMs]) =>
          ({ source, landingTable: table, sourceTable, op, tsMs, preview: '', tenantId, tenantName }))
      } catch {
        return [] // empty table
      }
    }))
    const fresh = perTable.flat()
    if (fresh.length > 0) {
      fresh.sort((a, b) => a.tsMs - b.tsMs)
      liveSinceTs = fresh[fresh.length - 1].tsMs
      const payload = `data: ${JSON.stringify({ type: 'change', events: fresh })}\n\n`
      for (const client of liveClients) client.write(payload)
    }
  } catch (e) {
    console.error('[live-changes] poll error:', e)
  } finally {
    pollInFlight = false
  }
}

setInterval(pollLiveChanges, 2000)

r.get('/events/stream', async (req, res) => {
  res.setHeader('Content-Type', 'text/event-stream')
  res.setHeader('Cache-Control', 'no-cache')
  res.setHeader('Connection', 'keep-alive')
  res.setHeader('X-Accel-Buffering', 'no')
  res.flushHeaders()

  // Per-client exclusion list (tables the browser has hidden), so a table the
  // user hid doesn't crowd the initial snapshot out from under them on refresh
  // — see buildExcludeClause's comment. Ongoing live pushes stay a single
  // shared broadcast to every client (unaffected by this) and keep being
  // filtered client-side, same as before.
  const excludeParam = typeof req.query.exclude === 'string' ? req.query.exclude : ''
  const excludeTables = new Set(excludeParam.split(',').map(t => t.trim()).filter(Boolean))

  // fetchRecentEvents already returns newest-first — that's the same invariant
  // the client keeps events in (new "change" pushes get prepended to the
  // front), so this must NOT be reversed before sending.
  const history = await fetchRecentEvents(50, excludeTables)
  res.write(`data: ${JSON.stringify({ type: 'history', events: history })}\n\n`)

  liveClients.add(res)
  req.on('close', () => liveClients.delete(res))
})

// A targeted single-row lookup, unlike the bulk queries above — filtering by an
// exact (source_table, ts_ms) DOES let ClickHouse use the raw tables' primary
// index (ORDER BY (source_table, ts_ms)) to jump straight to the right granule,
// so reading before_data/after_data here is cheap even though it's expensive
// in the bulk "recent N across every table" queries above.
r.get('/events/detail', async (req, res) => {
  const landingTable = String(req.query.landingTable || '')
  const sourceTable = String(req.query.sourceTable || '')
  const tsMs = String(req.query.tsMs || '')
  if (!SAFE_TABLE_NAME.test(landingTable)) return res.status(400).json({ error: 'Invalid landingTable' })
  if (!/^\d+$/.test(tsMs)) return res.status(400).json({ error: 'Invalid tsMs' })

  const escapedSourceTable = sourceTable.replace(/'/g, "''")
  try {
    const result = await chQuery<[string, string, string][]>(
      `SELECT op, before_data, after_data FROM raw.\`${landingTable}\` WHERE source_table = '${escapedSourceTable}' AND ts_ms = ${tsMs} LIMIT 1`
    )
    const row = result.data[0]
    if (!row) return res.status(404).json({ error: 'Record not found for that exact timestamp' })
    const [op, beforeData, afterData] = row
    // Strip the __op/__ts_ms/__before/__table keys Debezium's ExtractNewRecordState
    // injects into the payload — those are pipeline metadata, not record fields, and
    // showing them alongside real columns here would just be noise.
    const stripMeta = (obj: Record<string, unknown> | null) => {
      if (!obj) return null
      const clean: Record<string, unknown> = {}
      for (const [k, v] of Object.entries(obj)) if (!k.startsWith('__')) clean[k] = v
      return clean
    }
    res.json({
      op,
      before: stripMeta(beforeData ? JSON.parse(beforeData) : null),
      after: stripMeta(afterData ? JSON.parse(afterData) : null),
    })
  } catch (e) {
    res.status(500).json({ error: String(e) })
  }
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
