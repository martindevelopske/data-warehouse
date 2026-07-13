import { useEffect, useState } from 'react'
import { api } from '../api'
import type { ConnectorInfo } from '../types'

// Kafka Connect models connector state and task state independently — a
// connector can stay "RUNNING" (the coordinator/config is alive) even after
// its actual task has crashed and shows "FAILED" (no data is moving). Only
// checking connector.state reports green for a connector that has actually
// stopped processing.
function connectorHealth(info: ConnectorInfo): { label: string; ok: boolean } {
  const connState = info.status?.connector?.state ?? 'UNKNOWN'
  const tasks = info.status?.tasks ?? []
  if (connState !== 'RUNNING') return { label: connState, ok: false }
  const badTask = tasks.find(t => t.state !== 'RUNNING')
  if (badTask) return { label: badTask.state, ok: false }
  if (tasks.length === 0) return { label: 'NO TASKS', ok: false }
  return { label: 'RUNNING', ok: true }
}

export default function Connectors() {
  const [connectors, setConn] = useState<Record<string, ConnectorInfo>>({})
  const [loading, setLoading] = useState(true)
  const [busy, setBusy]       = useState<string | null>(null)
  const [traceModal, setTrace] = useState<{ name: string; taskId: number; trace: string } | null>(null)

  const load = async () => {
    setLoading(true)
    setConn(await api.connectors().catch(() => ({})))
    setLoading(false)
  }

  useEffect(() => { load() }, [])

  const restart = async (name: string) => {
    setBusy(name)
    await api.restartConnector(name)
    setTimeout(load, 2000)
    setBusy(null)
  }

  const remove = async (name: string) => {
    if (!confirm(`Delete connector "${name}"?`)) return
    setBusy(name)
    await api.deleteConnector(name)
    await load()
    setBusy(null)
  }

  const entries = Object.entries(connectors)

  return (
    <div className="page">
      <div className="page-header">
        <h1>Connectors</h1>
        <button className="btn btn-ghost" onClick={load} disabled={loading}>
          {loading ? 'Loading…' : '↻ Refresh'}
        </button>
      </div>

      {entries.length === 0 && !loading ? (
        <div className="card">
          <p className="empty">No connectors found. Apply a source first.</p>
        </div>
      ) : (
        <div className="connector-cards">
          {entries.map(([name, info]) => {
            const tasks   = info.status?.tasks ?? []
            const running = tasks.filter(t => t.state === 'RUNNING').length
            const { label, ok: isOk } = connectorHealth(info)

            return (
              <div key={name} className={`connector-card ${isOk ? '' : 'connector-card-error'}`}>
                <div className="connector-card-header">
                  <span className={`status-dot ${isOk ? 'green' : 'red'}`} />
                  <h3>{name}</h3>
                  <span className={`badge ${isOk ? 'badge-success' : 'badge-error'}`}>{label}</span>
                </div>

                <div className="connector-meta-grid">
                  <div>
                    <span className="meta-label">Tasks</span>
                    <span>{running}/{tasks.length} running</span>
                  </div>
                  <div>
                    <span className="meta-label">Worker</span>
                    <span className="text-muted text-sm">{info.status?.connector?.worker_id ?? '—'}</span>
                  </div>
                </div>

                {tasks.length > 0 && (
                  <div className="task-list">
                    {tasks.map(t => (
                      <div
                        key={t.id}
                        className={`task-row ${t.trace ? 'task-row-clickable' : ''}`}
                        onClick={() => t.trace && setTrace({ name, taskId: t.id, trace: t.trace })}
                        title={t.trace ? 'Click to view error' : undefined}
                      >
                        <span className={`status-dot sm ${t.state === 'RUNNING' ? 'green' : 'red'}`} />
                        <span className="text-muted text-sm">Task {t.id} — {t.state}</span>
                        {t.trace && <span className="task-trace-hint">View error ›</span>}
                      </div>
                    ))}
                  </div>
                )}

                <div className="connector-actions">
                  <button
                    className="btn btn-secondary btn-sm"
                    onClick={() => restart(name)}
                    disabled={busy === name}
                  >
                    ↻ Restart
                  </button>
                  <button
                    className="btn btn-danger btn-sm"
                    onClick={() => remove(name)}
                    disabled={busy === name}
                  >
                    Delete
                  </button>
                </div>
              </div>
            )
          })}
        </div>
      )}

      {traceModal && (
        <div className="modal-overlay" onClick={() => setTrace(null)}>
          <div className="modal modal-wide" onClick={e => e.stopPropagation()}>
            <div className="modal-header">
              <h2>{traceModal.name} — Task {traceModal.taskId} error</h2>
              <button className="btn-icon" onClick={() => setTrace(null)}>✕</button>
            </div>
            <div className="table-wrap preview-wrap">
              <pre className="trace-output">{traceModal.trace}</pre>
            </div>
            <div className="modal-footer">
              <span />
              <button className="btn btn-ghost" onClick={() => setTrace(null)}>Close</button>
            </div>
          </div>
        </div>
      )}
    </div>
  )
}
