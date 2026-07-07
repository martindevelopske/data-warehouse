import { useEffect, useState } from 'react'
import { api } from '../api'
import type { Table, Preview } from '../types'

type SortCol = 'rows' | 'bytes'
type SortDir = 'asc' | 'desc'

export default function Warehouse() {
  const [tables, setTables]       = useState<Table[]>([])
  const [filter, setFilter]       = useState('')
  const [preview, setPreview]     = useState<{ table: Table; data: Preview } | null>(null)
  const [loading, setLoading]     = useState(true)
  const [previewBusy, setPBusy]   = useState<string | null>(null)
  const [sortCol, setSortCol]     = useState<SortCol | null>(null)
  const [sortDir, setSortDir]     = useState<SortDir>('desc')

  useEffect(() => {
    api.tables().then(t => { setTables(t); setLoading(false) })
  }, [])

  const openPreview = async (t: Table) => {
    const key = `${t.database}.${t.name}`
    setPBusy(key)
    const data = await api.previewTable(t.database, t.name).catch(() => ({ columns: [], rows: [] }))
    setPreview({ table: t, data })
    setPBusy(null)
  }

  const toggleSort = (col: SortCol) => {
    if (sortCol === col) setSortDir(d => d === 'desc' ? 'asc' : 'desc')
    else { setSortCol(col); setSortDir('desc') }
  }

  const dbs = [...new Set(tables.map(t => t.database))].sort()
  const [activeDb, setActiveDb] = useState<string>('')
  useEffect(() => { if (dbs.length && !activeDb) setActiveDb(dbs[0]) }, [dbs.length])

  const visible = tables
    .filter(t => !activeDb || t.database === activeDb)
    .filter(t => !filter || t.name.toLowerCase().includes(filter.toLowerCase()))
    .sort((a, b) => {
      if (!sortCol) return 0
      const diff = a[sortCol] - b[sortCol]
      return sortDir === 'desc' ? -diff : diff
    })

  return (
    <div className="page">
      <div className="page-header">
        <h1>Warehouse</h1>
        <input
          className="search-input"
          placeholder="Search tables…"
          value={filter}
          onChange={e => setFilter(e.target.value)}
        />
      </div>

      {/* DB tabs */}
      <div className="tab-bar">
        {dbs.map(db => (
          <button
            key={db}
            className={`tab ${activeDb === db ? 'active' : ''}`}
            onClick={() => setActiveDb(db)}
          >
            {db}
          </button>
        ))}
        <button className={`tab ${!activeDb ? 'active' : ''}`} onClick={() => setActiveDb('')}>
          All
        </button>
      </div>

      <div className="card">
        {loading ? (
          <p className="empty">Loading tables…</p>
        ) : visible.length === 0 ? (
          <p className="empty">No tables found.</p>
        ) : (
          <table className="data-table data-table-clickable">
            <thead>
              <tr>
                <th>Database</th>
                <th>Table</th>
                <th>Engine</th>
                <th className="th-sortable" onClick={() => toggleSort('rows')}>
                  Rows {sortCol === 'rows' ? (sortDir === 'desc' ? '↓' : '↑') : '↕'}
                </th>
                <th className="th-sortable" onClick={() => toggleSort('bytes')}>
                  Size {sortCol === 'bytes' ? (sortDir === 'desc' ? '↓' : '↑') : '↕'}
                </th>
              </tr>
            </thead>
            <tbody>
              {visible.map(t => {
                const key = `${t.database}.${t.name}`
                return (
                  <tr key={key} onClick={() => openPreview(t)} className={previewBusy === key ? 'row-loading' : ''}>
                    <td className="text-muted">{t.database}</td>
                    <td><code>{t.name}</code></td>
                    <td><span className="badge badge-muted">{t.engine.replace('MergeTree', 'MTree')}</span></td>
                    <td>{t.rows.toLocaleString()}</td>
                    <td className="text-muted">{previewBusy === key ? 'Loading…' : t.size}</td>
                  </tr>
                )
              })}
            </tbody>
          </table>
        )}
      </div>

      {/* Preview modal */}
      {preview && (
        <div className="modal-overlay" onClick={() => setPreview(null)}>
          <div className="modal modal-wide" onClick={e => e.stopPropagation()}>
            <div className="modal-header">
              <h2><code>{preview.table.database}.{preview.table.name}</code></h2>
              <button className="btn-icon" onClick={() => setPreview(null)}>✕</button>
            </div>
            <div className="table-wrap preview-wrap">
              {preview.data.rows.length === 0 ? (
                <p className="empty">No rows.</p>
              ) : (
                <table className="data-table data-table-sm">
                  <thead>
                    <tr>{preview.data.columns.map(c => <th key={c}>{c}</th>)}</tr>
                  </thead>
                  <tbody>
                    {preview.data.rows.map((row, i) => (
                      <tr key={i}>
                        {(row as unknown[]).map((cell, j) => (
                          <td key={j} title={String(cell)}>
                            {String(cell).length > 40 ? String(cell).slice(0, 40) + '…' : String(cell)}
                          </td>
                        ))}
                      </tr>
                    ))}
                  </tbody>
                </table>
              )}
            </div>
            <div className="modal-footer">
              <span className="text-muted">{preview.data.rows.length} rows (max 200)</span>
              <button className="btn btn-ghost" onClick={() => setPreview(null)}>Close</button>
            </div>
          </div>
        </div>
      )}
    </div>
  )
}
