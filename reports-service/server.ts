import express from 'express'
import Handlebars from 'handlebars'
import { readFileSync } from 'fs'
import { join, dirname } from 'path'
import { fileURLToPath } from 'url'
import { query } from './clickhouse.js'

const __dir = dirname(fileURLToPath(import.meta.url))
const app    = express()
const PORT   = 5002

app.use(express.static(join(__dir, 'public')))

// ── template loader ───────────────────────────────────────────────────────────

function loadTemplate(name: string) {
  const src = readFileSync(join(__dir, 'templates', `${name}.html`), 'utf8')
  return Handlebars.compile(src)
}

Handlebars.registerHelper('eq', (a: unknown, b: unknown) => a === b)
Handlebars.registerHelper('or', (a: unknown, b: unknown) => a || b)
Handlebars.registerHelper('date', (v: string) => v ? v.substring(0, 10) : '—')
Handlebars.registerHelper('currency', (v: number) =>
  v != null ? Number(v).toLocaleString('en-KE', { minimumFractionDigits: 2 }) : '0.00'
)
Handlebars.registerHelper('status_label', (v: string) => {
  const map: Record<string, string> = {
    A: 'Active', L: 'Lapsed', C: 'Cancelled', RN: 'Renewed', X: 'Expired',
  }
  return map[v] ?? v ?? '—'
})

// ── list endpoints (for the UI) ───────────────────────────────────────────────

app.get('/api/policies', async (_req, res) => {
  const rows = await query(`
    SELECT
      pol_policy_no          AS policy_no,
      pol_client_policy_number AS client_ref,
      pol_cur_symbol         AS currency,
      pol_basic_premium      AS premium,
      pol_wef_dt             AS wef,
      pol_wet_dt             AS wet,
      pol_policy_status      AS status,
      pol_brn_sht_desc       AS branch,
      pol_pro_sht_desc       AS product
    FROM gib_marts.gin_policies_history
    WHERE NOT is_deleted AND valid_to = '2099-12-31 23:59:59'
      AND pol_policy_no != ''
    ORDER BY pol_wef_dt DESC
    LIMIT 200
  `)
  res.json(rows)
})

app.get('/api/quotations', async (_req, res) => {
  const rows = await query(`
    SELECT
      quot_code              AS id,
      quot_no                AS quot_no,
      quot_cur_symbol        AS currency,
      quot_premium           AS premium,
      quot_cover_from        AS cover_from,
      quot_cover_to          AS cover_to,
      quot_status            AS status,
      quot_prepared_by       AS prepared_by,
      quot_expiry_date       AS expiry,
      quot_agnt_sht_desc     AS agent
    FROM gib_marts.gin_quotations_history
    WHERE NOT is_deleted AND valid_to = '2099-12-31 23:59:59'
    ORDER BY quot_date DESC
    LIMIT 200
  `)
  res.json(rows)
})

// ── report endpoints ──────────────────────────────────────────────────────────

app.get('/report/policy/*', async (req, res) => { try {
  const no = (req.params as unknown as string[])[0]

  const [current] = await query(`
    SELECT *
    FROM gib_marts.gin_policies_history
    WHERE pol_policy_no = {no:String}
      AND NOT is_deleted AND valid_to = '2099-12-31 23:59:59'
    LIMIT 1
  `.replace('{no:String}', `'${no.replace(/'/g, "\\'")}'`))

  if (!current) return res.status(404).send('Policy not found')

  const history = await query(`
    SELECT is_deleted, valid_from, valid_to, pol_policy_status, pol_basic_premium, pol_nett_premium
    FROM gib_marts.gin_policies_history
    WHERE pol_policy_no = '${no.replace(/'/g, "\\'")}'
    ORDER BY valid_from DESC
    LIMIT 50
  `)

  const tpl  = loadTemplate('policy')
  const html = tpl({ policy: current, history, generatedAt: new Date().toISOString() })
  res.setHeader('Content-Type', 'text/html')
  res.send(html)
  } catch (e) { console.error(e); res.status(500).send(String(e)) } })

app.get('/report/quotation/:id', async (req, res) => { try {
  const id = parseInt(req.params.id, 10)

  const [current] = await query(`
    SELECT *
    FROM gib_marts.gin_quotations_history
    WHERE quot_code = ${id}
      AND NOT is_deleted AND valid_to = '2099-12-31 23:59:59'
    LIMIT 1
  `)

  if (!current) return res.status(404).send('Quotation not found')

  const history = await query(`
    SELECT is_deleted, valid_from, valid_to, quot_status, quot_premium
    FROM gib_marts.gin_quotations_history
    WHERE quot_code = ${id}
    ORDER BY valid_from DESC
    LIMIT 50
  `)

  const tpl  = loadTemplate('quotation')
  const html = tpl({ quotation: current, history, generatedAt: new Date().toISOString() })
  res.setHeader('Content-Type', 'text/html')
  res.send(html)
  } catch (e) { console.error(e); res.status(500).send(String(e)) } })

app.listen(PORT, () => console.log(`Reports service on http://localhost:${PORT}`))
