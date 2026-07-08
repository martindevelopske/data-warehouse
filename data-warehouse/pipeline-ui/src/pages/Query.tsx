import { useRef, useState } from 'react'

const PLACEHOLDER = `-- Run any ClickHouse SQL query
SELECT clnt_code, clnt_name, clnt_surname, clnt_status, valid_from
FROM crm_marts.tqc_clients_history
WHERE valid_to = '2099-12-31 23:59:59'
LIMIT 50`

type Result = { columns: string[]; rows: unknown[][]; rows_read?: number }

export default function Query() {
  const [sql, setSql]         = useState('')
  const [result, setResult]   = useState<Result | null>(null)
  const [error, setError]     = useState<string | null>(null)
  const [running, setRunning] = useState(false)
  const [elapsed, setElapsed] = useState<number | null>(null)
  const textareaRef           = useRef<HTMLTextAreaElement>(null)

  const run = async () => {
    const q = sql.trim()
    if (!q || running) return
    setRunning(true)
    setError(null)
    setResult(null)
    const t0 = Date.now()
    try {
      const res = await fetch('/api/query', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ sql: q }),
      })
      const data = await res.json()
      setElapsed(Date.now() - t0)
      if (!res.ok) setError(data.error ?? 'Unknown error')
      else setResult(data)
    } catch (e) {
      setError(String(e))
      setElapsed(Date.now() - t0)
    }
    setRunning(false)
  }

  const onKeyDown = (e: React.KeyboardEvent) => {
    if ((e.ctrlKey || e.metaKey) && e.key === 'Enter') { e.preventDefault(); run() }
  }

  return (
    <div className="page" style={{ display: 'flex', flexDirection: 'column', height: '100%', gap: 0 }}>
      <div className="page-header">
        <h1>Query</h1>
        <button className="btn btn-primary" onClick={run} disabled={running || !sql.trim()}>
          {running ? 'Running…' : '▶ Run'}&nbsp;<span style={{ opacity: 0.6, fontSize: 11 }}>Ctrl+Enter</span>
        </button>
      </div>

      {/* Editor */}
      <div style={{ padding: '0 24px 12px' }}>
        <textarea
          ref={textareaRef}
          className="sql-editor"
          value={sql}
          onChange={e => setSql(e.target.value)}
          onKeyDown={onKeyDown}
          placeholder={PLACEHOLDER}
          spellCheck={false}
          rows={8}
        />
      </div>

      {/* Results */}
      <div style={{ flex: 1, overflow: 'hidden', display: 'flex', flexDirection: 'column', padding: '0 24px 24px' }}>
        {error && (
          <div className="query-error">
            <strong>Error</strong>
            <pre>{error.replace(/^Error: ClickHouse error: /, '')}</pre>
          </div>
        )}

        {result && (
          <div style={{ flex: 1, display: 'flex', flexDirection: 'column', overflow: 'hidden' }}>
            <div style={{ fontSize: 12, color: 'var(--text-muted)', marginBottom: 8 }}>
              {result.rows.length} row{result.rows.length !== 1 ? 's' : ''}
              {result.rows_read ? ` · ${result.rows_read.toLocaleString()} rows read` : ''}
              {elapsed != null ? ` · ${elapsed}ms` : ''}
            </div>
            <div className="table-wrap" style={{ flex: 1, overflow: 'auto' }}>
              {result.rows.length === 0 ? (
                <p className="empty">Query returned no rows.</p>
              ) : (
                <table className="data-table data-table-sm">
                  <thead>
                    <tr>{result.columns.map(c => <th key={c}>{c}</th>)}</tr>
                  </thead>
                  <tbody>
                    {result.rows.map((row, i) => (
                      <tr key={i}>
                        {(row as unknown[]).map((cell, j) => {
                          const s = cell == null ? 'NULL' : String(cell)
                          return (
                            <td key={j} title={s} style={{ color: cell == null ? 'var(--text-muted)' : undefined }}>
                              {s.length > 60 ? s.slice(0, 60) + '…' : s}
                            </td>
                          )
                        })}
                      </tr>
                    ))}
                  </tbody>
                </table>
              )}
            </div>
          </div>
        )}

        {!result && !error && !running && (
          <div style={{ flex: 1, display: 'flex', alignItems: 'center', justifyContent: 'center', color: 'var(--text-muted)', fontSize: 13 }}>
            Write a query above and press Run or Ctrl+Enter
          </div>
        )}
      </div>
    </div>
  )
}
