import { useEffect, useState } from 'react'
import { api } from '../api'
import type { Status, ConnectorInfo, Event } from '../types'

const MAX_EVENTS = 100
const EXCLUDED_TABLES_KEY = 'dashboard.excludedTables'

function loadExcludedTables(): Set<string> {
  try {
    const raw = localStorage.getItem(EXCLUDED_TABLES_KEY)
    return raw ? new Set(JSON.parse(raw)) : new Set()
  } catch {
    return new Set()
  }
}

function saveExcludedTables(tables: Set<string>) {
  localStorage.setItem(EXCLUDED_TABLES_KEY, JSON.stringify([...tables]))
}

// Kafka Connect models connector state and task state independently — a
// connector can stay "RUNNING" (the coordinator/config is alive) even after
// its actual task has crashed and shows "FAILED" (no data is moving). Only
// checking connector.state, as this page used to, reports green for a
// connector that has actually stopped processing.
function connectorHealth(info: ConnectorInfo): { label: string; ok: boolean } {
  const connState = info.status?.connector?.state ?? 'UNKNOWN'
  const tasks = info.status?.tasks ?? []
  if (connState !== 'RUNNING') return { label: connState, ok: false }
  const badTask = tasks.find(t => t.state !== 'RUNNING')
  if (badTask) return { label: badTask.state, ok: false }
  if (tasks.length === 0) return { label: 'NO TASKS', ok: false }
  return { label: 'RUNNING', ok: true }
}

export default function Dashboard() {
  const [status, setStatus]     = useState<Status | null>(null)
  const [connectors, setConn]   = useState<Record<string, ConnectorInfo>>({})
  const [events, setEvents]     = useState<Event[]>([])
  const [loading, setLoading]   = useState(true)
  const [live, setLive]         = useState(false)
  const [freshKeys, setFreshKeys] = useState<Set<string>>(new Set())
  const [search, setSearch]         = useState('')
  const [sourceFilter, setSourceFilter] = useState('')
  const [actionFilter, setActionFilter] = useState('')
  const [tenantFilter, setTenantFilter] = useState('')
  const [sortCol, setSortCol]       = useState<'source' | 'sourceTable' | 'op' | 'tsMs' | ''>('')
  const [sortDir, setSortDir]       = useState<'asc' | 'desc'>('desc')
  const [excludedTables, setExcludedTables] = useState<Set<string>>(() => loadExcludedTables())
  const [viewTab, setViewTab] = useState<'live' | 'hidden'>('live')
  const [contextMenu, setContextMenu] = useState<{ x: number; y: number; table: string } | null>(null)
  const [detailEvent, setDetailEvent] = useState<Event | null>(null)
  const [detail, setDetail] = useState<{ op: string; before: Record<string, unknown> | null; after: Record<string, unknown> | null } | null>(null)
  const [detailError, setDetailError] = useState('')
  const [detailLoading, setDetailLoading] = useState(false)

  useEffect(() => {
    if (!contextMenu) return
    const dismiss = () => setContextMenu(null)
    window.addEventListener('click', dismiss)
    window.addEventListener('keydown', e => { if (e.key === 'Escape') dismiss() })
    return () => window.removeEventListener('click', dismiss)
  }, [contextMenu])

  const openDetail = async (e: Event) => {
    setDetailEvent(e)
    setDetail(null)
    setDetailError('')
    setDetailLoading(true)
    try {
      const d = await api.eventDetail(e.landingTable, e.sourceTable, e.tsMs)
      setDetail(d)
    } catch (err) {
      setDetailError(String(err))
    } finally {
      setDetailLoading(false)
    }
  }
  const closeDetail = () => { setDetailEvent(null); setDetail(null); setDetailError('') }

  const excludeTable = (table: string) => {
    setExcludedTables(prev => {
      const next = new Set(prev)
      next.add(table.toLowerCase())
      saveExcludedTables(next)
      return next
    })
  }

  const restoreTable = (table: string) => {
    setExcludedTables(prev => {
      const next = new Set(prev)
      next.delete(table.toLowerCase())
      saveExcludedTables(next)
      return next
    })
  }

  const load = async () => {
    setLoading(true)
    const [s, c] = await Promise.allSettled([api.status(), api.connectors()])
    if (s.status === 'fulfilled') setStatus(s.value)
    if (c.status === 'fulfilled') setConn(c.value)
    setLoading(false)
  }

  useEffect(() => { load() }, [])

  // Live-updating change feed via SSE — a single server-side poller broadcasts
  // to every connected client, so this stays cheap with multiple tabs open.
  const eventKey = (e: Event) => `${e.landingTable}-${e.tsMs}-${e.sourceTable}`
  useEffect(() => {
    // Passed server-side so a hidden table (e.g. a noisy workflow-engine log
    // table) doesn't crowd the initial snapshot out from under a fresh page
    // load — without this, hiding a table that dominates recent activity left
    // the feed looking empty on refresh until other, rarer tables' events
    // happened to arrive live. Read straight from localStorage rather than the
    // excludedTables state, since this effect only runs once on mount.
    const excludeParam = [...loadExcludedTables()].join(',')
    const es = new EventSource(`/api/events/stream?exclude=${encodeURIComponent(excludeParam)}`)
    es.onopen = () => setLive(true)
    es.onerror = () => setLive(false)
    es.onmessage = (msg) => {
      const payload = JSON.parse(msg.data) as { type: 'history' | 'change'; events: Event[] }
      if (payload.type === 'history') {
        setEvents(payload.events.slice(0, MAX_EVENTS))
      } else {
        setEvents(prev => [...payload.events].reverse().concat(prev).slice(0, MAX_EVENTS))
        const keys = new Set(payload.events.map(eventKey))
        setFreshKeys(keys)
        setTimeout(() => setFreshKeys(cur => {
          const next = new Set(cur)
          keys.forEach(k => next.delete(k))
          return next
        }), 2000)
      }
    }
    return () => es.close()
  }, [])

  const opLabel: Record<string, string> = { c: 'INSERT', u: 'UPDATE', d: 'DELETE', r: 'READ' }
  const opClass: Record<string, string> = { c: 'success', u: 'warning', d: 'error', r: 'muted' }

  const sources = [...new Set(events.map(e => e.source))].sort()
  const actions = [...new Set(events.map(e => e.op))].sort()
  const tenantLabel = (e: Event) => e.tenantName || e.tenantId || ''
  const tenants = [...new Set(events.map(tenantLabel).filter(Boolean))].sort()

  const toggleSort = (col: 'source' | 'sourceTable' | 'op' | 'tsMs') => {
    if (sortCol === col) setSortDir(d => d === 'desc' ? 'asc' : 'desc')
    else { setSortCol(col); setSortDir('desc') }
  }

  const q = search.trim().toLowerCase()
  const visible = events
    .filter(e => !excludedTables.has(e.sourceTable.toLowerCase()))
    .filter(e => !sourceFilter || e.source === sourceFilter)
    .filter(e => !actionFilter || e.op === actionFilter)
    .filter(e => !tenantFilter || tenantLabel(e) === tenantFilter)
    .filter(e => !q ||
      e.source.toLowerCase().includes(q) ||
      e.sourceTable.toLowerCase().includes(q) ||
      e.op.toLowerCase().includes(q) ||
      (opLabel[e.op] ?? '').toLowerCase().includes(q) ||
      tenantLabel(e).toLowerCase().includes(q))
    .sort((a, b) => {
      if (!sortCol) return 0
      const diff = sortCol === 'tsMs'
        ? Number(a.tsMs) - Number(b.tsMs)
        : a[sortCol].localeCompare(b[sortCol])
      return sortDir === 'desc' ? -diff : diff
    })

  return (
    <div className="page">
      <div className="page-header">
        <h1>Dashboard</h1>
        <button className="btn btn-ghost" onClick={load} disabled={loading}>
          {loading ? 'Loading…' : '↻ Refresh'}
        </button>
      </div>

      <div className="dashboard-layout">
        <div className="dashboard-main">
          {/* Metric cards */}
          <div className="metric-grid">
            <MetricCard label="Sources"    value={status?.sources ?? '—'}   icon="⬡" color="blue" />
            <MetricCard
              label="Connectors"
              value={status ? `${status.connectors.running}/${status.connectors.total}` : '—'}
              sub="running"
              icon="⇆"
              color={status && status.connectors.running < status.connectors.total ? 'red' : 'green'}
            />
            <MetricCard label="Topics"     value={status?.topics ?? '—'}    icon="⚡" color="purple" />
            <MetricCard label="Total Rows" value={status?.totalRows?.toLocaleString() ?? '—'} icon="▦" color="teal" />
          </div>

          {/* Live change feed */}
          <div className="card">
            <div className="card-header">
              <h2>Live Changes</h2>
              <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
                {viewTab === 'live' && (
                  <input
                    className="search-input"
                    placeholder="Search source, table, action…"
                    value={search}
                    onChange={e => setSearch(e.target.value)}
                  />
                )}
                <div className="live-indicator">
                  <span className={`status-dot sm ${live ? 'green pulse' : 'red'}`} />
                  {live ? 'Live' : 'Disconnected'}
                </div>
              </div>
            </div>

            <div className="tab-bar" style={{ margin: '0 18px' }}>
              <button className={`tab ${viewTab === 'live' ? 'active' : ''}`} onClick={() => setViewTab('live')}>
                Live
              </button>
              <button className={`tab ${viewTab === 'hidden' ? 'active' : ''}`} onClick={() => setViewTab('hidden')}>
                Hidden tables{excludedTables.size > 0 ? ` (${excludedTables.size})` : ''}
              </button>
            </div>

            {viewTab === 'hidden' ? (
              excludedTables.size === 0 ? (
                <p className="empty">No tables hidden. Click a table name in the Live tab to hide it.</p>
              ) : (
                <div className="table-wrap">
                  <table className="data-table">
                    <thead><tr><th>Table</th><th></th></tr></thead>
                    <tbody>
                      {[...excludedTables].sort().map(t => (
                        <tr key={t}>
                          <td><code>{t}</code></td>
                          <td>
                            <button className="btn btn-ghost btn-sm" onClick={() => restoreTable(t)}>
                              Show again
                            </button>
                          </td>
                        </tr>
                      ))}
                    </tbody>
                  </table>
                </div>
              )
            ) : (
              <>
                <div style={{ display: 'flex', gap: 8, padding: '12px 18px', borderBottom: '1px solid var(--border)' }}>
                  <select className="search-input" style={{ width: 160 }} value={sourceFilter} onChange={e => setSourceFilter(e.target.value)}>
                    <option value="">All sources</option>
                    {sources.map(s => <option key={s} value={s}>{s}</option>)}
                  </select>
                  <select className="search-input" style={{ width: 160 }} value={actionFilter} onChange={e => setActionFilter(e.target.value)}>
                    <option value="">All actions</option>
                    {actions.map(a => <option key={a} value={a}>{opLabel[a] ?? a}</option>)}
                  </select>
                  {tenants.length > 0 && (
                    <select className="search-input" style={{ width: 160 }} value={tenantFilter} onChange={e => setTenantFilter(e.target.value)}>
                      <option value="">All tenants</option>
                      {tenants.map(t => <option key={t} value={t}>{t}</option>)}
                    </select>
                  )}
                  {(sourceFilter || actionFilter || tenantFilter || search) && (
                    <button className="btn btn-ghost" onClick={() => { setSourceFilter(''); setActionFilter(''); setTenantFilter(''); setSearch('') }}>
                      Clear filters
                    </button>
                  )}
                </div>

                {events.length === 0 ? (
                  <p className="empty">No changes yet.</p>
                ) : visible.length === 0 ? (
                  <p className="empty">No changes match your search/filters.</p>
                ) : (
                  <div className="table-wrap scroll-y">
                    <table className="data-table data-table-clickable">
                      <thead>
                        <tr>
                          <th className="th-sortable" onClick={() => toggleSort('source')}>
                            Source {sortCol === 'source' ? (sortDir === 'desc' ? '↓' : '↑') : '↕'}
                          </th>
                          <th>Tenant</th>
                          <th className="th-sortable" onClick={() => toggleSort('sourceTable')}>
                            Table {sortCol === 'sourceTable' ? (sortDir === 'desc' ? '↓' : '↑') : '↕'}
                          </th>
                          <th className="th-sortable" onClick={() => toggleSort('op')}>
                            Op {sortCol === 'op' ? (sortDir === 'desc' ? '↓' : '↑') : '↕'}
                          </th>
                          <th className="th-sortable" onClick={() => toggleSort('tsMs')}>
                            Time {sortCol === 'tsMs' ? (sortDir === 'desc' ? '↓' : '↑') : '↕'}
                          </th>
                        </tr>
                      </thead>
                      <tbody>
                        {visible.map((e) => (
                          <tr
                            key={eventKey(e)}
                            className={freshKeys.has(eventKey(e)) ? 'row-fresh' : ''}
                            onClick={() => openDetail(e)}
                            title="Click to see what changed"
                          >
                            <td><span className="badge badge-muted">{e.source}</span></td>
                            <td className="text-muted">{tenantLabel(e) || '—'}</td>
                            <td>
                              <code
                                onContextMenu={(evt) => {
                                  evt.preventDefault()
                                  evt.stopPropagation()
                                  setContextMenu({ x: evt.clientX, y: evt.clientY, table: e.sourceTable })
                                }}
                                title={`${e.sourceTable} — right-click for options`}
                              >
                                {e.sourceTable}
                              </code>
                            </td>
                            <td>
                              <span className={`badge badge-${opClass[e.op] ?? 'muted'}`}>
                                {opLabel[e.op] ?? e.op}
                              </span>
                            </td>
                            <td className="text-muted">{new Date(Number(e.tsMs)).toLocaleString()}</td>
                          </tr>
                        ))}
                      </tbody>
                    </table>
                  </div>
                )}
              </>
            )}
          </div>
        </div>

        {/* Connector health sidebar */}
        <aside className="dashboard-aside">
          <div className="card">
            <div className="card-header">
              <h2>Connector Health</h2>
            </div>
            {Object.keys(connectors).length === 0 ? (
              <p className="empty">No connectors registered.</p>
            ) : (
              <ul className="connector-list">
                {Object.entries(connectors).map(([name, info]) => {
                  const { label, ok } = connectorHealth(info)
                  return (
                    <li key={name} className="connector-row">
                      <span className={`status-dot ${ok ? 'green' : 'red'}`} />
                      <div className="connector-info">
                        <span className="connector-name">{name}</span>
                        <span className="connector-meta">
                          {label} · {info.status?.tasks?.length ?? 0} task(s)
                        </span>
                      </div>
                      <span className={`badge ${ok ? 'badge-success' : 'badge-error'}`}>
                        {label}
                      </span>
                    </li>
                  )
                })}
              </ul>
            )}
          </div>
        </aside>
      </div>

      {contextMenu && (
        <div className="context-menu" style={{ left: contextMenu.x, top: contextMenu.y }}>
          <button onClick={() => { excludeTable(contextMenu.table); setContextMenu(null) }}>
            Hide "{contextMenu.table}"
          </button>
        </div>
      )}

      {detailEvent && (
        <div className="modal-overlay" onClick={closeDetail}>
          <div className="modal modal-wide" onClick={e => e.stopPropagation()}>
            <div className="modal-header">
              <div>
                <h2><code>{detailEvent.sourceTable}</code> — {opLabel[detailEvent.op] ?? detailEvent.op}</h2>
                <div className="text-muted" style={{ fontSize: 12, marginTop: 4 }}>
                  {new Date(Number(detailEvent.tsMs)).toLocaleString()}
                </div>
              </div>
              <button className="btn-icon" onClick={closeDetail}>✕</button>
            </div>
            <div className="preview-wrap" style={{ padding: 16 }}>
              {detailLoading ? (
                <p className="empty">Loading…</p>
              ) : detailError ? (
                <p className="empty">{detailError}</p>
              ) : detail?.op === 'u' && detail.before && detail.after ? (
                (() => {
                  const changed = diffFields(detail.before, detail.after)
                  return changed.length === 0 ? (
                    <p className="empty">No field-level differences found (before and after were identical).</p>
                  ) : (
                    <div className="table-wrap">
                      <table className="data-table data-table-sm">
                        <thead><tr><th>Field</th><th>Before</th><th>After</th></tr></thead>
                        <tbody>
                          {changed.map(([k, b, a]) => (
                            <tr key={k}>
                              <td><code>{k}</code></td>
                              <td className="text-muted">{fmtValue(b)}</td>
                              <td>{fmtValue(a)}</td>
                            </tr>
                          ))}
                        </tbody>
                      </table>
                    </div>
                  )
                })()
              ) : (
                <div className="table-wrap">
                  <table className="data-table data-table-sm">
                    <thead><tr><th>Field</th><th>Value</th></tr></thead>
                    <tbody>
                      {Object.entries(detail?.after ?? detail?.before ?? {}).map(([k, v]) => (
                        <tr key={k}><td><code>{k}</code></td><td>{fmtValue(v)}</td></tr>
                      ))}
                    </tbody>
                  </table>
                </div>
              )}
            </div>
          </div>
        </div>
      )}
    </div>
  )
}

function diffFields(before: Record<string, unknown>, after: Record<string, unknown>): Array<[string, unknown, unknown]> {
  const keys = new Set([...Object.keys(before), ...Object.keys(after)])
  const changed: Array<[string, unknown, unknown]> = []
  for (const k of keys) {
    if (JSON.stringify(before[k]) !== JSON.stringify(after[k])) changed.push([k, before[k], after[k]])
  }
  return changed.sort((a, b) => a[0].localeCompare(b[0]))
}

function fmtValue(v: unknown): string {
  if (v === null || v === undefined) return '—'
  if (typeof v === 'string' && v === '') return '(empty)'
  return String(v)
}

function MetricCard({ label, value, sub, icon, color }: {
  label: string; value: string | number; sub?: string; icon: string; color: string
}) {
  return (
    <div className={`metric-card metric-${color}`}>
      <div className="metric-icon">{icon}</div>
      <div className="metric-body">
        <div className="metric-value">{value}</div>
        <div className="metric-label">{label}{sub ? <span className="metric-sub"> {sub}</span> : null}</div>
      </div>
    </div>
  )
}
