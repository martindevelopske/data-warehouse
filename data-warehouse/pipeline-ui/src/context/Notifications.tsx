import { createContext, useContext, useReducer, useEffect, useRef, useCallback, ReactNode } from 'react'

export interface Notification {
  id:        string
  startedAt: number
  policyId:  number
  baseline:  number   // ts_ms of the mart record before the edit
  changed:   string
  phase:     'waiting' | 'propagated' | 'error'
  elapsed?:  number
  error?:    string
}

type Action =
  | { type: 'ADD';      notification: Notification }
  | { type: 'UPDATE';   id: string; updates: Partial<Notification> }
  | { type: 'CLEAR_ALL' }

function reducer(state: Notification[], action: Action): Notification[] {
  switch (action.type) {
    case 'ADD':       return [action.notification, ...state]
    case 'UPDATE':    return state.map(n => n.id === action.id ? { ...n, ...action.updates } : n)
    case 'CLEAR_ALL': return []
    default:          return state
  }
}

const STORAGE_KEY = 'pipeline_notifications'

function load(): Notification[] {
  try { return JSON.parse(localStorage.getItem(STORAGE_KEY) ?? '[]') } catch { return [] }
}

interface ContextValue {
  notifications: Notification[]
  add:   (n: Omit<Notification, 'id'>) => string
  clear: () => void
}

const Ctx = createContext<ContextValue | null>(null)

export function NotificationsProvider({ children }: { children: ReactNode }) {
  const [notifications, dispatch] = useReducer(reducer, undefined, load)
  // Keep a ref so the polling effect always sees current notifications without re-subscribing
  const notifRef = useRef(notifications)
  notifRef.current = notifications

  useEffect(() => {
    localStorage.setItem(STORAGE_KEY, JSON.stringify(notifications))
  }, [notifications])

  // Poll every 3s for all waiting notifications
  useEffect(() => {
    const interval = setInterval(async () => {
      const waiting = notifRef.current.filter(n => n.phase === 'waiting')
      for (const n of waiting) {
        try {
          const res  = await fetch(`/api/policies/${n.policyId}/version`)
          const data = await res.json() as { found: boolean; ts_ms: number }
          if (data.found && Number(data.ts_ms) > Number(n.baseline)) {
            const elapsed = Math.round((Date.now() - n.startedAt) / 1000)
            dispatch({ type: 'UPDATE', id: n.id, updates: { phase: 'propagated', elapsed } })
          }
        } catch { /* network hiccup — retry next tick */ }
      }
    }, 3000)
    return () => clearInterval(interval)
  }, []) // runs once for the lifetime of the provider

  const add = useCallback((n: Omit<Notification, 'id'>): string => {
    const id = `${Date.now()}-${Math.random().toString(36).slice(2)}`
    dispatch({ type: 'ADD', notification: { ...n, id } })
    return id
  }, [])

  const clear = useCallback(() => dispatch({ type: 'CLEAR_ALL' }), [])

  return <Ctx.Provider value={{ notifications, add, clear }}>{children}</Ctx.Provider>
}

export function useNotifications() {
  const ctx = useContext(Ctx)
  if (!ctx) throw new Error('useNotifications must be used within NotificationsProvider')
  return ctx
}
