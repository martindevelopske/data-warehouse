import { useEffect, useState } from 'react'
import { api } from '../api'
import type { Status, ConnectorInfo, Event } from '../types'

export default function Dashboard() {
  const [status, setStatus]     = useState<Status | null>(null)
  const [connectors, setConn]   = useState<Record<string, ConnectorInfo>>({})
  const [events, setEvents]     = useState<Event[]>([])
  const [loading, setLoading]   = useState(true)

  const load = async () => {
    setLoading(true)
    const [s, c, e] = await Promise.allSettled([api.status(), api.connectors(), api.recentEvents()])
    if (s.status === 'fulfilled') setStatus(s.value)
    if (c.status === 'fulfilled') setConn(c.value)
    if (e.status === 'fulfilled') setEvents(e.value)
    setLoading(false)
  }

  useEffect(() => { load() }, [])

  const opLabel: Record<string, string> = { c: 'INSERT', u: 'UPDATE', d: 'DELETE', r: 'READ' }
  const opClass: Record<string, string> = { c: 'success', u: 'warning', d: 'error', r: 'muted' }

  return (
    <div className="page">
      <div className="page-header">
        <h1>Dashboard</h1>
        <button className="btn btn-ghost" onClick={load} disabled={loading}>
          {loading ? 'Loading…' : '↻ Refresh'}
        </button>
      </div>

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

      <div className="two-col">
        {/* Connector health */}
        <div className="card">
          <div className="card-header">
            <h2>Connector Health</h2>
          </div>
          {Object.keys(connectors).length === 0 ? (
            <p className="empty">No connectors registered.</p>
          ) : (
            <ul className="connector-list">
              {Object.entries(connectors).map(([name, info]) => {
                const state = info.status?.connector?.state ?? 'UNKNOWN'
                return (
                  <li key={name} className="connector-row">
                    <span className={`status-dot ${state === 'RUNNING' ? 'green' : 'red'}`} />
                    <div className="connector-info">
                      <span className="connector-name">{name}</span>
                      <span className="connector-meta">
                        {state} · {info.status?.tasks?.length ?? 0} task(s)
                      </span>
                    </div>
                    <span className={`badge ${state === 'RUNNING' ? 'badge-success' : 'badge-error'}`}>
                      {state}
                    </span>
                  </li>
                )
              })}
            </ul>
          )}
        </div>

        {/* Recent CDC events */}
        <div className="card">
          <div className="card-header">
            <h2>Recent CDC Events</h2>
          </div>
          {events.length === 0 ? (
            <p className="empty">No events yet.</p>
          ) : (
            <div className="table-wrap">
              <table className="data-table">
                <thead>
                  <tr>
                    <th>Table</th>
                    <th>Op</th>
                    <th>Time</th>
                  </tr>
                </thead>
                <tbody>
                  {events.slice(0, 20).map((e, i) => (
                    <tr key={i}>
                      <td><code>{e.sourceTable}</code></td>
                      <td>
                        <span className={`badge badge-${opClass[e.op] ?? 'muted'}`}>
                          {opLabel[e.op] ?? e.op}
                        </span>
                      </td>
                      <td className="text-muted">{new Date(Number(e.tsMs)).toLocaleTimeString()}</td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          )}
        </div>
      </div>
    </div>
  )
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
