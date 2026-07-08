import { useEffect, useState } from 'react'
import { useNavigate } from 'react-router-dom'
import { api } from '../api'
import { useNotifications } from '../context/Notifications'
import type { Policy } from '../types'

const STATUS_OPTIONS = ['authorized', 'unauthorized', 'lapsed', 'new business', 'cancelled']

const STATUS_BADGE: Record<string, string> = {
  authorized:     'badge-success',
  unauthorized:   'badge-warning',
  lapsed:         'badge-error',
  'new business': 'badge-muted',
  cancelled:      'badge-error',
}

function fmtDate(val: string | undefined) {
  return val ? String(val).slice(0, 10) : ''
}

function fmtDatetimeLocal(val: string | undefined) {
  return val ? String(val).replace(' ', 'T').slice(0, 19) : ''
}

export default function Policies() {
  const { add }          = useNotifications()
  const navigate         = useNavigate()
  const [rows, setRows]       = useState<Policy[]>([])
  const [source, setSource]   = useState<'mart' | 'postgres'>('postgres')
  const [loading, setLoading] = useState(true)
  const [editing, setEditing] = useState<Policy | null>(null)
  const [saving, setSaving]   = useState(false)
  const [banner, setBanner]   = useState<string | null>(null)

  const load = () =>
    api.policies().then(r => { setRows(r.rows); setSource(r.source); setLoading(false) })

  useEffect(() => { load() }, [])

  const handleSave = async () => {
    if (!editing) return
    setSaving(true)
    setBanner(null)
    try {
      const v        = await api.policyVersion(editing.policy_id)
      const baseline = v.ts_ms

      await api.updatePolicy(editing.policy_id, editing)

      const changed = [
        `status → ${editing.status}`,
        `premium → ${Number(editing.premium).toLocaleString()}`,
        `effective date → ${fmtDate(editing.effective_date)}`,
      ].join(' · ')

      add({ startedAt: Date.now(), policyId: editing.policy_id, baseline, changed, phase: 'waiting' })

      setEditing(null)
      setBanner('notif')
    } catch (e) {
      setBanner('error:' + String(e))
    } finally {
      setSaving(false)
    }
  }

  const field = (label: string, children: React.ReactNode) => (
    <div className="form-field">
      <label>{label}</label>
      {children}
    </div>
  )

  return (
    <div className="page">
      <div className="page-header">
        <h1>Policies</h1>
        <span className={`badge ${source === 'mart' ? 'badge-success' : 'badge-warning'}`}>
          {source === 'mart' ? 'Live from mart' : 'Direct from Postgres'}
        </span>
        <button className="btn btn-ghost btn-sm" onClick={load}>↻ Refresh</button>
      </div>

      {banner === 'notif' && (
        <div className="inline-banner inline-banner-info">
          Change sent through the pipeline —{' '}
          <button className="banner-link" onClick={() => navigate('/notifications')}>
            view in Notifications ↗
          </button>
          <button className="banner-close" onClick={() => setBanner(null)}>✕</button>
        </div>
      )}
      {banner?.startsWith('error:') && (
        <div className="inline-banner inline-banner-error">
          {banner.slice(6)}
          <button className="banner-close" onClick={() => setBanner(null)}>✕</button>
        </div>
      )}

      <p className="text-muted text-sm" style={{ marginBottom: 16 }}>
        Edit a record to trigger the CDC pipeline end-to-end. Changes appear in the Notifications tab when propagated.
      </p>

      <div className="card">
        {loading ? (
          <p className="empty">Loading…</p>
        ) : (
          <table className="data-table">
            <thead>
              <tr>
                <th>ID</th>
                <th>Client ID</th>
                <th>Status</th>
                <th>Premium</th>
                <th>Effective Date</th>
                <th>Created At</th>
                <th style={{ width: 80 }}></th>
              </tr>
            </thead>
            <tbody>
              {rows.map(row => (
                <tr key={row.policy_id}>
                  <td><code>{row.policy_id}</code></td>
                  <td>{row.client_id}</td>
                  <td>
                    <span className={`badge ${STATUS_BADGE[row.status] ?? 'badge-muted'}`}>
                      {row.status}
                    </span>
                  </td>
                  <td style={{ fontVariantNumeric: 'tabular-nums' }}>
                    {Number(row.premium).toLocaleString('en-KE', { minimumFractionDigits: 2 })}
                  </td>
                  <td>{fmtDate(row.effective_date)}</td>
                  <td className="text-muted">{String(row.created_at).slice(0, 19)}</td>
                  <td>
                    <button className="btn btn-secondary btn-sm" onClick={() => setEditing({ ...row })}>
                      Edit
                    </button>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        )}
      </div>

      {editing && (
        <div className="modal-overlay" onClick={() => !saving && setEditing(null)}>
          <div className="modal" onClick={e => e.stopPropagation()}>
            <div className="modal-header">
              <h2>Edit Policy <code>#{editing.policy_id}</code></h2>
              <button className="btn-icon" onClick={() => !saving && setEditing(null)}>✕</button>
            </div>

            <div className="form-grid">
              {field('Client ID',
                <input type="number" min={1} value={editing.client_id}
                  onChange={e => setEditing(p => p && ({ ...p, client_id: Number(e.target.value) }))} />
              )}
              {field('Status',
                <select value={editing.status}
                  onChange={e => setEditing(p => p && ({ ...p, status: e.target.value }))}>
                  {STATUS_OPTIONS.map(s => <option key={s} value={s}>{s}</option>)}
                </select>
              )}
              {field('Premium',
                <input type="number" min={0} step="0.01" value={editing.premium}
                  onChange={e => setEditing(p => p && ({ ...p, premium: e.target.value }))} />
              )}
              {field('Effective Date',
                <input type="date" value={fmtDate(editing.effective_date)}
                  onChange={e => setEditing(p => p && ({ ...p, effective_date: e.target.value }))} />
              )}
              {field('Created At',
                <input type="datetime-local" value={fmtDatetimeLocal(editing.created_at)}
                  onChange={e => setEditing(p => p && ({ ...p, created_at: e.target.value }))} />
              )}
            </div>

            <div className="modal-footer">
              <span className="text-muted text-sm">
                Postgres → Debezium → Kafka → ClickHouse → dbt
              </span>
              <div style={{ display: 'flex', gap: 8 }}>
                <button className="btn btn-ghost" onClick={() => setEditing(null)} disabled={saving}>
                  Cancel
                </button>
                <button className="btn btn-primary" onClick={handleSave} disabled={saving}>
                  {saving ? 'Saving…' : 'Save & Watch Pipeline'}
                </button>
              </div>
            </div>
          </div>
        </div>
      )}
    </div>
  )
}
