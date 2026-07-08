import { useEffect, useState } from 'react'

export type ToastState =
  | { phase: 'sending' }
  | { phase: 'waiting'; elapsed: number }
  | { phase: 'propagated'; elapsed: number; changed: string }
  | { phase: 'error'; message: string }

interface ToastProps {
  state: ToastState | null
  onDismiss: () => void
}

const BORDER: Record<string, string> = {
  sending:    'var(--muted)',
  waiting:    'var(--accent)',
  propagated: 'var(--success)',
  error:      'var(--error)',
}

const ICON: Record<string, string> = {
  sending:    '⟳',
  waiting:    '⟳',
  propagated: '✓',
  error:      '✕',
}

export default function Toast({ state, onDismiss }: ToastProps) {
  const [elapsed, setElapsed] = useState(0)

  useEffect(() => {
    if (!state || state.phase !== 'waiting') { setElapsed(0); return }
    const t = setInterval(() => setElapsed(e => e + 1), 1000)
    return () => clearInterval(t)
  }, [state?.phase])

  if (!state) return null

  const border = BORDER[state.phase]
  const icon   = ICON[state.phase]
  const spinning = state.phase === 'sending' || state.phase === 'waiting'

  return (
    <div className="toast" style={{ borderLeftColor: border }}>
      <span className={`toast-icon${spinning ? ' toast-spin' : ''}`} style={{ color: border }}>
        {icon}
      </span>
      <div className="toast-body">
        {state.phase === 'sending' && (
          <>
            <div className="toast-title">Sending to source…</div>
            <div className="toast-sub">Writing change to Postgres</div>
          </>
        )}
        {state.phase === 'waiting' && (
          <>
            <div className="toast-title">Waiting for pipeline…</div>
            <div className="toast-sub">CDC → Kafka → ClickHouse → dbt · {elapsed}s elapsed</div>
          </>
        )}
        {state.phase === 'propagated' && (
          <>
            <div className="toast-title">Propagated in {state.elapsed}s</div>
            <div className="toast-sub">{state.changed}</div>
          </>
        )}
        {state.phase === 'error' && (
          <>
            <div className="toast-title">Error</div>
            <div className="toast-sub">{state.message}</div>
          </>
        )}
      </div>
      <button className="toast-close" onClick={onDismiss}>✕</button>
    </div>
  )
}
