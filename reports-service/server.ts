import express from 'express'
import Handlebars from 'handlebars'
import { readFileSync } from 'fs'
import { join, dirname } from 'path'
import { fileURLToPath } from 'url'
import { query } from './clickhouse.js'
import { cubeLoad } from './cube.js'

const __dir = dirname(fileURLToPath(import.meta.url))
const app    = express()
const PORT   = 5002
app.use(express.json())

// Prevent unhandled rejections from crashing the process
process.on('unhandledRejection', (err) => console.error('[unhandled]', err))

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

app.get('/api/policies', async (_req, res) => { try {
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
  } catch (e) { console.error(e); res.json([]) } })

app.get('/api/quotations', async (_req, res) => { try {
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
  } catch (e) { console.error(e); res.json([]) } })

app.get('/api/clients', async (_req, res) => { try {
  const rows = await query(`
    SELECT
      clnt_code              AS id,
      clnt_name              AS name,
      clnt_first_name        AS first_name,
      clnt_surname           AS surname,
      clnt_other_names       AS other_names,
      clnt_sht_desc          AS short_code,
      clnt_type              AS type,
      clnt_status            AS status,
      clnt_gender            AS gender,
      clnt_title             AS title,
      clnt_email_addrs       AS email,
      clnt_tel               AS tel,
      clnt_tel2              AS tel2,
      clnt_sms_tel           AS sms_tel,
      clnt_id_reg_no         AS id_no,
      clnt_pin               AS pin,
      clnt_passport_no       AS passport,
      clnt_driving_licence   AS driving_licence,
      clnt_physical_addrs    AS physical_addr,
      clnt_postal_addrs      AS postal_addr,
      clnt_website           AS website,
      clnt_wef               AS wef,
      clnt_brn_code          AS branch_code,
      clnt_date_created      AS date_created,
      valid_from
    FROM crm_marts.tqc_clients_history
    WHERE NOT is_deleted AND valid_to = '2099-12-31 23:59:59'
    ORDER BY clnt_name ASC
    LIMIT 200
  `)
  res.json(rows)
  } catch (e) { console.error(e); res.json([]) } })

app.get('/api/clients/:id', async (req, res) => { try {
  const id = parseInt(req.params.id, 10)
  const rows = await query(`
    SELECT * EXCEPT (is_deleted, valid_to)
    FROM crm_marts.tqc_clients_history
    WHERE clnt_code = ${id}
      AND NOT is_deleted AND valid_to = '2099-12-31 23:59:59'
    LIMIT 1
  `)
  res.json(rows[0] ?? null)
  } catch (e) { console.error(e); res.status(500).json({ error: String(e) }) } })

// ── client lookup helper ──────────────────────────────────────────────────────

function trimDots(s: unknown): string {
  return String(s ?? '').replace(/^[\s.]+|[\s.]+$/g, '')
}

async function fetchAgent(agntCode: unknown) {
  const code = Number(agntCode)
  if (!code || isNaN(code)) return null
  try {
    const [row] = await query(`
      SELECT
        agn_code, agn_sht_desc, agn_name, agn_contact_person, agn_contact_title,
        agn_email_address, agn_tel1, agn_tel2, agn_fax, agn_web_address,
        agn_physical_address, agn_postal_address, agn_pin, agn_acc_no,
        agn_status, agn_date_created, agn_reg_code, agn_agent_commission
      FROM crm_marts.tqc_agencies_history
      WHERE agn_code = ${code}
        AND NOT is_deleted AND valid_to = '2099-12-31 23:59:59'
      LIMIT 1
    `)
    return row ?? null
  } catch { return null }
}

async function fetchClient(prpCode: unknown) {
  const code = Number(prpCode)
  if (!code || isNaN(code)) return null
  try {
    const [row] = await query(`
      SELECT
        clnt_code, clnt_sht_desc, clnt_name, clnt_first_name, clnt_surname,
        clnt_other_names, clnt_title, clnt_type, clnt_status, clnt_gender,
        clnt_id_reg_no, clnt_pin, clnt_passport_no, clnt_driving_licence,
        clnt_email_addrs, clnt_tel, clnt_tel2, clnt_sms_tel, clnt_fax,
        clnt_physical_addrs, clnt_postal_addrs, clnt_city, clnt_country,
        clnt_website, clnt_date_created, clnt_wef,
        clnt_marital_status, clnt_nationality_code, clnt_occupation,
        clnt_employer_name, clnt_monthly_income
      FROM crm_marts.tqc_clients_history
      WHERE clnt_code = ${code}
        AND NOT is_deleted AND valid_to = '2099-12-31 23:59:59'
      LIMIT 1
    `)
    if (!row) return null
    const fullName = trimDots(
      [row.clnt_title, row.clnt_first_name, row.clnt_surname].filter(Boolean).join(' ')
    )
    return {
      ...row,
      display_name: trimDots(row.clnt_name) || fullName || String(code),
      clnt_name:        trimDots(row.clnt_name),
      clnt_first_name:  trimDots(row.clnt_first_name),
      clnt_surname:     trimDots(row.clnt_surname),
      clnt_other_names: trimDots(row.clnt_other_names),
    }
  } catch { return null }
}

// ── report endpoints ──────────────────────────────────────────────────────────

app.get('/report/policy/*', async (req, res) => { try {
  const no = (req.params as unknown as string[])[0]

  const [current] = await query(`
    SELECT *
    FROM gib_marts.gin_policies_history
    WHERE pol_policy_no = '${no.replace(/'/g, "\\'")}'
      AND NOT is_deleted AND valid_to = '2099-12-31 23:59:59'
    LIMIT 1
  `)

  if (!current) return res.status(404).send('Policy not found')

  const [history, client, agent] = await Promise.all([
    query(`
      SELECT is_deleted, valid_from, valid_to, pol_policy_status, pol_basic_premium, pol_nett_premium
      FROM gib_marts.gin_policies_history
      WHERE pol_policy_no = '${no.replace(/'/g, "\\'")}'
      ORDER BY valid_from DESC
      LIMIT 50
    `),
    fetchClient((current as any).pol_prp_code),
    fetchAgent((current as any).pol_agnt_agent_code),
  ])

  const tpl  = loadTemplate('policy')
  const html = tpl({ policy: current, history, client, agent, generatedAt: new Date().toISOString() })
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

  const [history, client, agent] = await Promise.all([
    query(`
      SELECT is_deleted, valid_from, valid_to, quot_status, quot_premium
      FROM gib_marts.gin_quotations_history
      WHERE quot_code = ${id}
      ORDER BY valid_from DESC
      LIMIT 50
    `),
    fetchClient((current as any).quot_prp_code),
    fetchAgent((current as any).quot_agnt_agent_code),
  ])

  const tpl  = loadTemplate('quotation')
  const html = tpl({ quotation: current, history, client, agent, generatedAt: new Date().toISOString() })
  res.setHeader('Content-Type', 'text/html')
  res.send(html)
  } catch (e) { console.error(e); res.status(500).send(String(e)) } })

// ── transactional report definitions ─────────────────────────────────────────

const REPORTS = [
  {
    id: 'policy-status',
    title: 'Policy Status Overview',
    description: 'Policy count and total premium by status',
    icon: '📋',
    category: 'Policies',
    sql: `SELECT pol_policy_status AS Status, count() AS Policies,
      round(sum(pol_basic_premium),2) AS Total_Premium,
      round(avg(pol_basic_premium),2) AS Avg_Premium
      FROM gib_marts.gin_policies_history
      WHERE NOT is_deleted AND valid_to='2099-12-31 23:59:59'
      GROUP BY Status ORDER BY Policies DESC`,
  },
  {
    id: 'agent-leaderboard',
    title: 'Agent Leaderboard',
    description: 'Top 20 agents ranked by total premium written',
    icon: '🏆',
    category: 'Agents',
    sql: `SELECT pol_agnt_sht_desc AS Agent, count() AS Policies,
      round(sum(pol_basic_premium),2) AS Total_Premium,
      round(avg(pol_basic_premium),2) AS Avg_Premium
      FROM gib_marts.gin_policies_history
      WHERE NOT is_deleted AND valid_to='2099-12-31 23:59:59' AND pol_agnt_sht_desc != ''
      GROUP BY Agent ORDER BY Total_Premium DESC LIMIT 20`,
  },
  {
    id: 'branch-performance',
    title: 'Branch Performance',
    description: 'Policy volume and premium by branch with status breakdown',
    icon: '🏢',
    category: 'Operations',
    sql: `SELECT pol_brn_sht_desc AS Branch, count() AS Policies,
      round(sum(pol_basic_premium),2) AS Total_Premium,
      countIf(pol_policy_status='A') AS Active,
      countIf(pol_policy_status='L') AS Lapsed,
      countIf(pol_policy_status='C') AS Cancelled,
      countIf(pol_policy_status='RN') AS Renewed
      FROM gib_marts.gin_policies_history
      WHERE NOT is_deleted AND valid_to='2099-12-31 23:59:59' AND pol_brn_sht_desc != ''
      GROUP BY Branch ORDER BY Total_Premium DESC`,
  },
  {
    id: 'product-mix',
    title: 'Product Mix',
    description: 'Policy count and premium by insurance product line',
    icon: '📦',
    category: 'Policies',
    sql: `SELECT pol_pro_sht_desc AS Product, pol_cur_symbol AS CCY,
      count() AS Policies,
      round(sum(pol_basic_premium),2) AS Total_Premium,
      round(avg(pol_basic_premium),2) AS Avg_Premium
      FROM gib_marts.gin_policies_history
      WHERE NOT is_deleted AND valid_to='2099-12-31 23:59:59' AND pol_pro_sht_desc != ''
      GROUP BY Product, CCY ORDER BY Total_Premium DESC LIMIT 30`,
  },
  {
    id: 'expiring-soon',
    title: 'Expiring Policies (90 days)',
    description: 'Active policies expiring within the next 90 days',
    icon: '⏰',
    category: 'Operations',
    sql: `SELECT pol_policy_no AS Policy_No, pol_pro_sht_desc AS Product,
      pol_brn_sht_desc AS Branch, pol_agnt_sht_desc AS Agent,
      pol_cur_symbol AS CCY, round(pol_basic_premium,2) AS Premium,
      substring(pol_wef_dt,1,10) AS WEF, substring(pol_wet_dt,1,10) AS Expiry
      FROM gib_marts.gin_policies_history
      WHERE NOT is_deleted AND valid_to='2099-12-31 23:59:59'
        AND pol_policy_status='A'
        AND toDate(pol_wet_dt) BETWEEN today() AND today() + INTERVAL 90 DAY
      ORDER BY pol_wet_dt ASC LIMIT 200`,
  },
  {
    id: 'monthly-trend',
    title: 'Monthly New Business',
    description: 'Policies written and premium per month over the last 24 months',
    icon: '📈',
    category: 'Trends',
    sql: `SELECT formatDateTime(toDate(pol_wef_dt),'%Y-%m') AS Month,
      count() AS Policies,
      round(sum(pol_basic_premium),2) AS Total_Premium
      FROM gib_marts.gin_policies_history
      WHERE NOT is_deleted AND valid_to='2099-12-31 23:59:59'
        AND toDate(pol_wef_dt) >= today() - INTERVAL 24 MONTH
      GROUP BY Month ORDER BY Month ASC`,
  },
  {
    id: 'quotation-pipeline',
    title: 'Quotation Pipeline',
    description: 'Quotations grouped by status with premium totals',
    icon: '💼',
    category: 'Sales',
    sql: `SELECT quot_status AS Status, count() AS Quotations,
      round(sum(quot_premium),2) AS Total_Premium,
      round(avg(quot_premium),2) AS Avg_Premium
      FROM gib_marts.gin_quotations_history
      WHERE NOT is_deleted AND valid_to='2099-12-31 23:59:59'
      GROUP BY Status ORDER BY Quotations DESC`,
  },
  {
    id: 'top-clients',
    title: 'Top Clients by Portfolio',
    description: 'Clients ranked by total premium value across all active policies',
    icon: '👥',
    category: 'Clients',
    sql: `SELECT replaceRegexpAll(c.clnt_name,'^[\\.\\s]+|[\\.\\s]+$','') AS Client,
      c.clnt_type AS Type, count() AS Policies,
      round(sum(p.pol_basic_premium),2) AS Total_Premium
      FROM gib_marts.gin_policies_history p
      LEFT JOIN crm_marts.tqc_clients_history c
        ON toInt64(p.pol_prp_code)=toInt64(c.clnt_code)
        AND NOT c.is_deleted AND c.valid_to='2099-12-31 23:59:59'
      WHERE NOT p.is_deleted AND p.valid_to='2099-12-31 23:59:59' AND c.clnt_name!=''
      GROUP BY Client,Type ORDER BY Total_Premium DESC LIMIT 20`,
  },
  {
    id: 'renewal-pipeline',
    title: 'Renewal Pipeline',
    description: 'Policies due for renewal by agent in the next 60 days',
    icon: '🔄',
    category: 'Operations',
    sql: `SELECT pol_agnt_sht_desc AS Agent, pol_brn_sht_desc AS Branch,
      count() AS Policies_Due,
      round(sum(pol_basic_premium),2) AS At_Risk_Premium
      FROM gib_marts.gin_policies_history
      WHERE NOT is_deleted AND valid_to='2099-12-31 23:59:59'
        AND pol_policy_status='A'
        AND toDate(pol_wet_dt) BETWEEN today() AND today() + INTERVAL 60 DAY
        AND pol_agnt_sht_desc != ''
      GROUP BY Agent,Branch ORDER BY Policies_Due DESC`,
  },
]

app.get('/api/reports', (_req, res) => {
  res.json(REPORTS.map(({ id, title, description, icon, category }) =>
    ({ id, title, description, icon, category })))
})

app.get('/api/reports/:id', async (req, res) => { try {
  const report = REPORTS.find(r => r.id === req.params.id)
  if (!report) return res.status(404).json({ error: 'Report not found' })
  const rows = await query(report.sql)
  const columns = rows.length ? Object.keys(rows[0] as object) : []
  res.json({ title: report.title, description: report.description, columns, rows })
  } catch (e) { console.error(e); res.status(500).json({ error: String(e) }) } })

app.get('/api/schema', async (_req, res) => { try {
  const rows = await query(`
    SELECT database, table, name, type
    FROM system.columns
    WHERE (database,table) IN (
      ('gib_marts','gin_policies_history'),
      ('gib_marts','gin_quotations_history'),
      ('crm_marts','tqc_clients_history'),
      ('crm_marts','tqc_agencies_history')
    )
    AND name NOT IN ('is_deleted','valid_from','valid_to','_sign','_version')
    ORDER BY database, table, position
  `)
  const schema: Record<string, Record<string, Array<{name:string,type:string}>>> = {}
  for (const r of rows as any[]) {
    schema[r.database] ??= {}
    schema[r.database][r.table] ??= []
    schema[r.database][r.table].push({ name: r.name, type: r.type })
  }
  res.json(schema)
  } catch (e) { console.error(e); res.status(500).json({ error: String(e) }) } })

const ALLOWED_TABLES = new Set([
  'gib_marts.gin_policies_history',
  'gib_marts.gin_quotations_history',
  'crm_marts.tqc_clients_history',
  'crm_marts.tqc_agencies_history',
])

app.post('/api/adhoc', async (req, res) => { try {
  const { table, fields = [], groupBy = [], filters = [], limit = 100, orderBy } = req.body
  if (!ALLOWED_TABLES.has(table)) return res.status(400).json({ error: 'Table not allowed' })
  const [db, tbl] = table.split('.')

  const selects = fields.length ? fields.map((f: any) => {
    const alias = f.alias || f.col
    if (!f.agg || f.agg === 'none') return `\`${f.col}\` AS \`${alias}\``
    if (f.agg === 'count') return `count() AS \`${alias || 'Count'}\``
    if (f.agg === 'count_distinct') return `uniq(\`${f.col}\`) AS \`${alias}\``
    return `${f.agg}(\`${f.col}\`) AS \`${alias}\``
  }) : ['*']

  const where = ["NOT is_deleted", "valid_to='2099-12-31 23:59:59'"]
  for (const fl of filters as any[]) {
    const v = String(fl.val).replace(/'/g, "\\'")
    if (fl.op === 'LIKE' || fl.op === 'NOT LIKE')
      where.push(`\`${fl.col}\` ${fl.op} '%${v}%'`)
    else
      where.push(`\`${fl.col}\` ${fl.op} '${v}'`)
  }

  const groupClause = groupBy.length ? `GROUP BY ${(groupBy as string[]).map(c=>`\`${c}\``).join(',')}` : ''
  const orderClause = orderBy ? `ORDER BY ${orderBy}` : ''
  const sql = `SELECT ${selects.join(',')} FROM \`${db}\`.\`${tbl}\`
    WHERE ${where.join(' AND ')} ${groupClause} ${orderClause} LIMIT ${Math.min(Number(limit)||100,1000)}`

  const rows = await query(sql)
  const columns = rows.length ? Object.keys(rows[0] as object) : []
  res.json({ columns, rows })
  } catch (e) { console.error(e); res.status(400).json({ error: String(e) }) } })

// ── Cube proxy ────────────────────────────────────────────────────────────────
// The browser never touches Cube directly — the API secret stays server-side.

app.post('/api/cube/load', async (req, res) => { try {
  const result = await cubeLoad(req.body)
  res.json(result)
  } catch (e) { console.error('[cube]', e); res.status(502).json({ error: String(e) }) } })

app.listen(PORT, () => console.log(`Reports service on http://localhost:${PORT}`))
