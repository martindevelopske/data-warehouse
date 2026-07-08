import { useEffect, useState } from 'react'
import { useNotifications, type Notification } from '../context/Notifications'

function elapsed(n: Notification): number {
  if (n.elapsed !== undefined) return n.elapsed
  return Math.floor((Date.now() - n.startedAt) / 1000)
}

function fmtTime(ts: number): string {
  return new Date(ts).toLocaleTimeString([], { hour: '2-digit', minute: '2-digit', second: '2-digit' })
}

function fmtDate(ts: number): string {
  const d = new Date(ts)
  const today = new Date()
  if (d.toDateString() === today.toDateString()) return 'Today'
  return d.toLocaleDateString([], { month: 'short', day: 'numeric' })
}

function buildEmailBody(n: Notification): { subject: string; body: string } {
  const parts = Object.fromEntries(
    n.changed.split(' · ').map(p => {
      const [k, v] = p.split(' → ')
      return [k.trim(), v?.trim() ?? '']
    })
  )
  const status  = parts['status']  ?? '—'
  const premium = parts['premium'] ?? '—'
  const date    = parts['effective date'] ?? '—'
  const time    = fmtTime(n.startedAt)

  return {
    subject: `Your Policy #${n.policyId} Has Been Updated`,
    body:
`Dear Valued Client,

We would like to inform you that a change has been made to your insurance policy. Please review the updated details below.

  Policy Number:   ${n.policyId}
  Status:          ${status}
  Premium:         KES ${premium}
  Effective Date:  ${date}
  Date of Change:  ${fmtDate(n.startedAt)} at ${time}

If you did not request this change or have any questions, please contact your agent or our customer service team immediately.

  Phone:   0800 720 xxx
  Email:   support@gib.co.ke
  Hours:   Mon – Fri, 8:00 AM – 5:00 PM

Thank you for choosing GIB Insurance.

Warm regards,
GIB Insurance — Customer Services`,
  }
}

const PHASE_LABEL: Record<string, string> = {
  waiting:    'In flight',
  propagated: 'Propagated',
  error:      'Error',
}

const PHASE_BADGE: Record<string, string> = {
  waiting:    'badge-warning',
  propagated: 'badge-success',
  error:      'badge-error',
}

export default function Notifications() {
  const { notifications, clear } = useNotifications()
  const [, tick] = useState(0)

  useEffect(() => {
    const t = setInterval(() => tick(n => n + 1), 1000)
    return () => clearInterval(t)
  }, [])

  const waiting = notifications.filter(n => n.phase === 'waiting').length

  return (
    <div className="page">
      <div className="page-header">
        <h1>Notifications</h1>
        {waiting > 0 && (
          <span className="badge badge-warning" style={{ fontSize: 12 }}>
            {waiting} in flight
          </span>
        )}
        <div style={{ flex: 1 }} />
        {notifications.length > 0 && (
          <button className="btn btn-ghost btn-sm" onClick={clear}>Clear all</button>
        )}
      </div>

      {notifications.length === 0 ? (
        <div className="card">
          <p className="empty">No notifications yet. Edit a policy on the Policies page to trigger the CDC pipeline.</p>
        </div>
      ) : (
        <div className="notif-list">
          {notifications.map(n => {
            const email = n.phase === 'propagated' ? buildEmailBody(n) : null
            return (
              <div key={n.id}>
                {/* Pipeline card */}
                <div className={`notif-card notif-${n.phase}`}>
                  <div className="notif-header">
                    <span className="notif-title">Policy #{n.policyId}</span>
                    <span className={`badge ${PHASE_BADGE[n.phase]}`}>
                      {n.phase === 'waiting' && <span className="notif-spinner">⟳ </span>}
                      {PHASE_LABEL[n.phase]}
                    </span>
                    <span className="notif-time">{fmtDate(n.startedAt)} · {fmtTime(n.startedAt)}</span>
                  </div>

                  <div className="notif-body">
                    <div className="notif-changed">{n.changed}</div>
                    {n.phase === 'waiting' && (
                      <div className="notif-sub">
                        CDC → Kafka → ClickHouse → dbt · <strong>{elapsed(n)}s</strong> elapsed
                      </div>
                    )}
                    {n.phase === 'propagated' && (
                      <div className="notif-sub">
                        Propagated end-to-end in <strong>{n.elapsed}s</strong>
                      </div>
                    )}
                    {n.phase === 'error' && (
                      <div className="notif-sub notif-error-text">{n.error}</div>
                    )}
                  </div>

                  <div className="notif-pipeline">
                    <PipelineStep label="Postgres"   done={true} />
                    <div className="notif-pipe-line" />
                    <PipelineStep label="Kafka"      done={n.phase !== 'waiting' || elapsed(n) > 3} />
                    <div className="notif-pipe-line" />
                    <PipelineStep label="ClickHouse" done={n.phase !== 'waiting' || elapsed(n) > 6} />
                    <div className="notif-pipe-line" />
                    <PipelineStep label="dbt"        done={n.phase === 'propagated' || n.phase === 'error'} />
                    <div className="notif-pipe-line" />
                    <PipelineStep label="Mart"       done={n.phase === 'propagated'} />
                  </div>
                </div>

                {/* Simulated email — only shown once propagated */}
                {email && (
                  <div className="sim-email">
                    <div className="sim-email-header">
                      <span className="sim-email-icon">✉</span>
                      <div className="sim-email-meta">
                        <div className="sim-email-from">
                          <span className="sim-email-label">From</span>
                          <span>no-reply@gib.co.ke</span>
                        </div>
                        <div className="sim-email-from">
                          <span className="sim-email-label">To</span>
                          <span>client+policy{n.policyId}@example.com</span>
                        </div>
                        <div className="sim-email-subject">{email.subject}</div>
                      </div>
                      <span className="sim-email-badge">Simulated</span>
                    </div>
                    <pre className="sim-email-body">{email.body}</pre>
                  </div>
                )}
              </div>
            )
          })}
        </div>
      )}
    </div>
  )
}

function PipelineStep({ label, done }: { label: string; done: boolean }) {
  return (
    <div className="notif-step">
      <div className={`notif-step-dot ${done ? 'done' : ''}`} />
      <span className="notif-step-label">{label}</span>
    </div>
  )
}
