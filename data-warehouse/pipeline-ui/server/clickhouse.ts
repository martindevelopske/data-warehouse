import { cfg } from './config.js'

export async function chQuery<T = unknown[][]>(sql: string): Promise<{ data: T; meta: { name: string }[] }> {
  const resp = await fetch(`${cfg.clickhouseUrl}/?default_format=JSONCompact`, {
    method: 'POST',
    body: sql,
  })
  if (!resp.ok) throw new Error(`ClickHouse error: ${await resp.text()}`)
  return resp.json()
}

export async function chExec(sql: string): Promise<void> {
  const resp = await fetch(cfg.clickhouseUrl, { method: 'POST', body: sql })
  // Ignore "already exists" / "doesn't exist" errors from IF NOT EXISTS / IF EXISTS
  if (!resp.ok) {
    const text = await resp.text()
    if (!text.includes('already exists') && !text.includes("doesn't exist") && !text.includes('UNKNOWN_TABLE')) {
      throw new Error(text)
    }
  }
}

export async function applySqlFile(filePath: string): Promise<string[]> {
  const { readFile } = await import('fs/promises')
  const sql = await readFile(filePath, 'utf8')
  const errors: string[] = []
  for (const raw of sql.split(';')) {
    const stmt = raw.trim().replace(/^--.*$/gm, '').trim()
    if (!stmt) continue
    try { await chExec(stmt) } catch (e) { errors.push(String(e)) }
  }
  return errors
}
