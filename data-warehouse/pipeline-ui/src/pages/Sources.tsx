import React, { useEffect, useRef, useState } from 'react'
import { api } from '../api'
import type { Source, SourceSchema, LoadableTable } from '../types'

const BLANK: Source = {
  name: '', type: 'postgres', host: '', connector_host: '', port: 5432,
  database: '', user: '', password: '', schemas: ['public'],
  tenant_id: '', tenant_name: '',
}

const PORT_DEFAULTS: Record<string, number> = {
  postgres: 5432, mysql: 3306, oracle: 1521, sqlserver: 1433,
}

export default function Sources() {
  const [sources, setSources]   = useState<Source[]>([])
  const [form, setForm]         = useState<Source>(BLANK)
  const [editingName, setEditing] = useState<string | null>(null)
  const [showModal, setModal]   = useState(false)
  const [log, setLog]           = useState<string[]>([])
  const [busy, setBusy]         = useState<string | null>(null)
  const logRef                  = useRef<HTMLDivElement>(null)
  const [inspect, setInspect]       = useState<{ source: Source; schemas: SourceSchema[] } | null>(null)
  const [inspectBusy, setIBusy]     = useState<string | null>(null)
  const [bulkSource, setBulkSource] = useState<Source | null>(null)
  const [deployConfirm, setDeployConfirm] = useState<Source | null>(null)
  const [testState, setTestState] = useState<{ state: 'idle' | 'testing' | 'ok' | 'error'; error?: string }>({ state: 'idle' })

  useEffect(() => { api.sources().then(setSources) }, [])
  useEffect(() => { logRef.current?.scrollTo(0, logRef.current.scrollHeight) }, [log])
  useEffect(() => { setTestState({ state: 'idle' }) }, [form])

  const openAdd = () => { setForm(BLANK); setEditing(null); setModal(true); setTestState({ state: 'idle' }) }
  const openEdit = (s: Source) => { setForm({ ...s }); setEditing(s.name); setModal(true); setTestState({ state: 'idle' }) }
  const closeModal = () => { setModal(false); setEditing(null) }

  const handleTestConnection = async () => {
    setTestState({ state: 'testing' })
    try {
      const s = { ...form, connector_host: form.connector_host || form.host }
      const result = await api.testSource(s)
      setTestState(result.ok ? { state: 'ok' } : { state: 'error', error: result.error })
    } catch (e) {
      setTestState({ state: 'error', error: String(e) })
    }
  }

  const handleSave = async () => {
    const s = { ...form, connector_host: form.connector_host || form.host }
    if (editingName) {
      await api.updateSource(editingName, s)
    } else {
      await api.addSource(s)
    }
    setSources(await api.sources())
    closeModal()
  }

  const handleDelete = async (name: string) => {
    if (!confirm(`Delete source "${name}"?`)) return
    await api.deleteSource(name)
    setSources(await api.sources())
  }

  const openInspect = async (s: Source) => {
    setInspect({ source: s, schemas: [] })  // open modal immediately with loading state
    try {
      const schemas = await api.inspectSource(s.name)
      setInspect({ source: s, schemas })
    } catch (e) {
      setInspect(null)
      alert(`Inspection failed: ${e}`)
    }
  }

  async function streamSSE(url: string, onLine: (line: string) => void, opts?: RequestInit) {
    const res = await fetch(url, { method: 'POST', ...opts })
    const reader = res.body!.getReader()
    const dec = new TextDecoder()
    let buf = ''
    while (true) {
      const { done, value } = await reader.read()
      if (done) break
      buf += dec.decode(value, { stream: true })
      const parts = buf.split('\n\n')
      buf = parts.pop() ?? ''
      for (const part of parts) {
        const match = part.match(/^data: (.+)$/m)
        if (!match) continue
        const payload = JSON.parse(match[1])
        if (payload === '__done__') return
        onLine(payload)
      }
    }
  }

  const handleDeploy = async (sourceName: string) => {
    setDeployConfirm(null)
    setBusy(`deploy:${sourceName}`)
    setLog([])
    await streamSSE(`/api/sources/${sourceName}/deploy`, line => setLog(prev => [...prev, line]))
    setBusy(null)
  }

  const handleDbt = async () => {
    setBusy('dbt')
    setLog([])
    await streamSSE('/api/dbt/run', line => setLog(prev => [...prev, line]), {
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ auto: true }),
    })
    setBusy(null)
  }


  return (
    <div className="page">
      <div className="page-header">
        <h1>Sources</h1>
        <div className="header-actions">
          <button className="btn btn-ghost" onClick={openAdd}>+ Add Source</button>
          <button className="btn btn-secondary" onClick={handleDbt} disabled={!!busy}>
            {busy === 'dbt' ? 'Running…' : '▶ Run dbt'}
          </button>
        </div>
      </div>

      <div className="card">
        {sources.length === 0 ? (
          <p className="empty">No sources configured. Add one to get started.</p>
        ) : (
          <table className="data-table data-table-clickable">
            <thead>
              <tr><th>Name</th><th>Type</th><th>Host</th><th>Database</th><th>Schemas</th><th>Tenant</th><th></th></tr>
            </thead>
            <tbody>
              {sources.map(s => (
                <tr key={s.name} onClick={() => openInspect(s)} className={inspectBusy === s.name ? 'row-loading' : ''}>
                  <td><strong>{s.name}</strong></td>
                  <td><span className="badge badge-muted">{s.type}</span></td>
                  <td className="text-muted">{s.host}:{s.port}</td>
                  <td>{s.database}</td>
                  <td className="text-muted">{inspectBusy === s.name ? 'Connecting…' : s.schemas.join(', ')}</td>
                  <td className="text-muted">
                    {s.tenant_id ? <span className="badge badge-muted">{s.tenant_name || s.tenant_id}</span> : '—'}
                  </td>
                  <td>
                    <div style={{ display: 'flex', gap: 6 }} onClick={e => e.stopPropagation()}>
                      <button
                        className="btn btn-sm btn-primary"
                        onClick={() => setDeployConfirm(s)}
                        title="Generate config and deploy connectors for this source"
                        disabled={!!busy}
                      >
                        {busy === `deploy:${s.name}` ? 'Deploying…' : '⚡ Deploy'}
                      </button>
                      <button
                        className="btn-icon"
                        onClick={() => setBulkSource(s)}
                        title="Bulk load tables into ClickHouse"
                        disabled={!!busy}
                      >
                        {busy === `bulk:${s.name}` ? '…' : '⬇'}
                      </button>
                      <button className="btn-icon" onClick={() => openEdit(s)} title="Edit">✎</button>
                      <button className="btn-icon danger" onClick={() => handleDelete(s.name)} title="Delete">✕</button>
                    </div>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        )}
      </div>

      {(log.length > 0 || busy) && (
        <div className="card">
          <div className="card-header">
            <h2>Output</h2>
            <button className="btn btn-ghost btn-sm" onClick={() => setLog([])}>Clear</button>
          </div>
          <div className="log-output" ref={logRef}>
            {log.map((line, i) => (
              <div key={i} className={
                line.startsWith('▶') ? 'log-section' :
                line.includes('ERROR') || line.includes('failed') ? 'log-error' :
                line.startsWith('✓') ? 'log-success' : ''
              }>
                {line}
              </div>
            ))}
          </div>
        </div>
      )}

      {inspect && (
        <InspectModal
          source={inspect.source}
          schemas={inspect.schemas}
          onClose={() => setInspect(null)}
        />
      )}

      {bulkSource && (
        <BulkLoadModal
          source={bulkSource}
          onClose={() => setBulkSource(null)}
        />
      )}

      {deployConfirm && (
        <DeployConfirmModal
          source={deployConfirm}
          onConfirm={() => handleDeploy(deployConfirm.name)}
          onCancel={() => setDeployConfirm(null)}
        />
      )}

      {showModal && (
        <div className="modal-overlay" onClick={closeModal}>
          <div className="modal" onClick={e => e.stopPropagation()}>
            <div className="modal-header">
              <h2>{editingName ? `Edit Source — ${editingName}` : 'Add Data Source'}</h2>
              <button className="btn-icon" onClick={closeModal}>✕</button>
            </div>

            <div className="form-grid">
              <Field label="Name" required>
                <input
                  value={form.name}
                  onChange={e => setForm(f => ({ ...f, name: e.target.value }))}
                  placeholder="e.g. insurance_prod"
                  disabled={!!editingName}
                />
              </Field>

              <Field label="Type" required>
                <select value={form.type} onChange={e => {
                  const type = e.target.value as Source['type']
                  setForm(f => ({ ...f, type, port: PORT_DEFAULTS[type] ?? f.port }))
                }}>
                  <option value="postgres">PostgreSQL</option>
                  <option value="mysql">MySQL / MariaDB</option>
                  <option value="oracle">Oracle</option>
                  <option value="sqlserver">SQL Server</option>
                </select>
              </Field>

              <Field label="Host (for introspection)" required>
                <input value={form.host} onChange={e => setForm(f => ({ ...f, host: e.target.value }))} placeholder="localhost or IP" />
              </Field>

              <Field label="Connector Host (inside Docker)">
                <input value={form.connector_host ?? ''} onChange={e => setForm(f => ({ ...f, connector_host: e.target.value }))} placeholder="Same as host if not using Docker" />
              </Field>

              <Field label="Port" required>
                <input type="number" value={form.port} onChange={e => setForm(f => ({ ...f, port: Number(e.target.value) }))} />
              </Field>

              <Field label="Database" required>
                <input value={form.database} onChange={e => setForm(f => ({ ...f, database: e.target.value }))} placeholder="database name" />
              </Field>

              <Field label="User" required>
                <input value={form.user} onChange={e => setForm(f => ({ ...f, user: e.target.value }))} />
              </Field>

              <Field label="Password" required>
                <input type="password" value={form.password} onChange={e => setForm(f => ({ ...f, password: e.target.value }))} />
              </Field>

              <Field label="Schemas (comma-separated)" required className="full-width">
                <input
                  value={form.schemas.join(', ')}
                  onChange={e => setForm(f => ({ ...f, schemas: e.target.value.split(',').map(s => s.trim()).filter(Boolean) }))}
                  placeholder="public, hr, finance"
                />
              </Field>

              <Field label="Tenant ID">
                <input
                  value={form.tenant_id ?? ''}
                  onChange={e => setForm(f => ({ ...f, tenant_id: e.target.value }))}
                  placeholder="optional — which tenant owns this database"
                />
              </Field>

              <Field label="Tenant name">
                <input
                  value={form.tenant_name ?? ''}
                  onChange={e => setForm(f => ({ ...f, tenant_name: e.target.value }))}
                  placeholder="optional — human-readable tenant name"
                />
              </Field>
            </div>

            <div className="modal-footer" style={{ flexWrap: 'wrap', gap: 8 }}>
              {testState.state === 'ok' && (
                <span style={{ color: 'var(--success)', fontSize: 13 }}>✓ Connection succeeded</span>
              )}
              {testState.state === 'error' && (
                <span style={{ color: 'var(--danger)', fontSize: 13 }} title={testState.error}>
                  ✕ {testState.error}
                </span>
              )}
              <div style={{ flex: 1 }} />
              <button
                className="btn btn-secondary"
                onClick={handleTestConnection}
                disabled={testState.state === 'testing' || !form.host || !form.database || !form.user}
              >
                {testState.state === 'testing' ? 'Testing…' : 'Test Connection'}
              </button>
              <button className="btn btn-ghost" onClick={closeModal}>Cancel</button>
              <button
                className="btn btn-primary"
                onClick={handleSave}
                disabled={!form.name || !form.host || !form.database}
              >
                {editingName ? 'Save Changes' : 'Add Source'}
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  )
}

function Field({ label, required, children, className }: {
  label: string; required?: boolean; children: React.ReactNode; className?: string
}) {
  return (
    <div className={`form-field ${className ?? ''}`}>
      <label>{label}{required && <span className="required">*</span>}</label>
      {children}
    </div>
  )
}

type RowState = { state: 'idle' | 'loading' | 'done' | 'error'; rows?: number; msg?: string }

function DeployConfirmModal({ source, onConfirm, onCancel }: {
  source: Source
  onConfirm: () => void
  onCancel: () => void
}) {
  return (
    <div className="modal-overlay" onClick={onCancel}>
      <div className="modal" style={{ maxWidth: 480 }} onClick={e => e.stopPropagation()}>
        <div className="modal-header" style={{ borderBottom: '2px solid #fca5a5' }}>
          <h2 style={{ color: '#b91c1c' }}>⚠ Deploy {source.name}?</h2>
        </div>
        <div className="modal-body" style={{ display: 'flex', flexDirection: 'column', gap: 16 }}>
          <p style={{ fontSize: 14 }}>
            Deploying rebuilds the infrastructure for this source from scratch. This is a <strong>destructive action</strong> that cannot be undone.
          </p>
          <div style={{ background: '#fef2f2', border: '1px solid #fca5a5', borderRadius: 6, padding: '12px 16px', fontSize: 13, display: 'flex', flexDirection: 'column', gap: 8 }}>
            <div><strong style={{ color: '#b91c1c' }}>What will be destroyed:</strong></div>
            <div>• All raw ClickHouse tables for <strong>{source.name}</strong> are dropped and recreated empty</div>
            <div>• All Debezium CDC connectors for <strong>{source.name}</strong> are deleted and re-registered</div>
            <div>• Any data not yet promoted to the marts layer will be lost</div>
          </div>
          <div style={{ background: '#f0fdf4', border: '1px solid #86efac', borderRadius: 6, padding: '12px 16px', fontSize: 13, display: 'flex', flexDirection: 'column', gap: 8 }}>
            <div><strong style={{ color: '#166534' }}>What is safe:</strong></div>
            <div>• Mart tables (point-in-time history) are not touched</div>
            <div>• Other sources are not affected</div>
          </div>
          <p style={{ fontSize: 13, color: '#6b7280' }}>
            After deploying you will need to bulk-load this source again to repopulate raw data and re-run dbt to refresh the marts.
          </p>
        </div>
        <div className="modal-footer">
          <button className="btn btn-ghost" onClick={onCancel}>Cancel</button>
          <button
            className="btn btn-primary"
            style={{ background: '#b91c1c', borderColor: '#b91c1c' }}
            onClick={onConfirm}
          >
            Yes, Deploy {source.name}
          </button>
        </div>
      </div>
    </div>
  )
}

function BulkLoadModal({ source, onClose }: {
  source: Source
  onClose: () => void
}) {
  const [tables, setTables]       = useState<LoadableTable[]>([])
  const [fetching, setFetching]   = useState(true)
  const [filter, setFilter]       = useState('')
  const [selected, setSelected]   = useState<Set<string>>(new Set())
  const [status, setStatus]       = useState<Record<string, RowState>>({})
  const [dbtStatus, setDbtStatus] = useState<Record<string, 'idle' | 'running' | 'done' | 'error'>>({})
  const [log, setLog]             = useState<string[]>([])
  const [reset, setReset]         = useState(false)
  const logRef                    = useRef<HTMLDivElement>(null)
  const filterRef                 = useRef<HTMLInputElement>(null)

  useEffect(() => {
    api.loadableTables(source.name)
      .then(rows => { setTables(rows); setFetching(false) })
      .catch(() => setFetching(false))
    setTimeout(() => filterRef.current?.focus(), 50)
  }, [source.name])

  useEffect(() => { logRef.current?.scrollTo(0, logRef.current.scrollHeight) }, [log])

  const visible = filter
    ? tables.filter(t => t.table.includes(filter.toLowerCase()))
    : tables
  const visibleSlice = visible.slice(0, 200)
  const visibleKeys  = visibleSlice.map(t => `${t.schema}.${t.table}`)

  const anyLoading = Object.values(status).some(s => s.state === 'loading')

  const allVisibleSelected = visibleKeys.length > 0 && visibleKeys.every(k => selected.has(k))
  const someVisibleSelected = visibleKeys.some(k => selected.has(k))

  const toggleRow = (key: string) =>
    setSelected(prev => { const n = new Set(prev); n.has(key) ? n.delete(key) : n.add(key); return n })

  const toggleAllVisible = () =>
    setSelected(prev => {
      const n = new Set(prev)
      if (allVisibleSelected) visibleKeys.forEach(k => n.delete(k))
      else visibleKeys.forEach(k => n.add(k))
      return n
    })

  // Stream a bulk-load SSE and update per-row status from output lines
  const runStream = async (keys: string[], label: string) => {
    setStatus(prev => {
      const n = { ...prev }
      keys.forEach(k => { n[k] = { state: 'loading' } })
      return n
    })
    setLog([`▶ ${label}`])

    try {
      const res = await fetch(`/api/sources/${source.name}/bulk-load`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ tables: keys, reset }),
      })
      const reader = res.body!.getReader()
      const dec = new TextDecoder()
      let buf = ''
      while (true) {
        const { done, value } = await reader.read()
        if (done) break
        buf += dec.decode(value, { stream: true })
        const parts = buf.split('\n\n')
        buf = parts.pop() ?? ''
        for (const part of parts) {
          const m = part.match(/^data: (.+)$/m)
          if (!m) continue
          const line: string = JSON.parse(m[1])
          if (line === '__done__') break
          setLog(prev => [...prev, line])
          // "  ✓  tq_gis.gin_quotations: 1,234 rows"
          const ok     = line.match(/✓\s+(\S+\.\S+):\s*([\d,]+)\s*rows/)
          const err    = line.match(/✕\s+(\S+\.\S+):/)
          const dbtOk  = line.match(/__dbt_ok__\s+(\S+)/)
          if (ok)    setStatus(prev => ({ ...prev, [ok[1]]:  { state: 'done',  rows: parseInt(ok[2].replace(/,/g, ''), 10) } }))
          if (err)   setStatus(prev => ({ ...prev, [err[1]]: { state: 'error', msg: line } }))
          if (dbtOk) setDbtStatus(prev => ({ ...prev, [dbtOk[1]]: 'done' }))
          if (line.includes('▶ Running dbt for')) {
            setDbtStatus(prev => {
              const n = { ...prev }
              keys.forEach(k => { if (!n[k] || n[k] === 'idle') n[k] = 'running' })
              return n
            })
          }
        }
      }
    } catch (e) {
      setStatus(prev => {
        const n = { ...prev }
        keys.forEach(k => { if (n[k]?.state === 'loading') n[k] = { state: 'error', msg: String(e) } })
        return n
      })
    }
    // Any still-loading rows (empty tables produce no output line) → done with 0 rows
    setStatus(prev => {
      const n = { ...prev }
      keys.forEach(k => { if (n[k]?.state === 'loading') n[k] = { state: 'done', rows: 0 } })
      return n
    })
  }

  const loadOne      = (t: LoadableTable) => runStream([`${t.schema}.${t.table}`], `Loading ${t.table}…`)
  const loadSelected = () => runStream(Array.from(selected), `Loading ${selected.size} tables…`)

  const safeName = (s: string) => s.replace(/[^a-zA-Z0-9_]/g, '_')

  const runDbt = async (t: LoadableTable) => {
    const key    = `${t.schema}.${t.table}`
    const sn     = safeName(t.table)
    const models = [`stg_${sn}`, `${sn}_history`]
    setDbtStatus(prev => ({ ...prev, [key]: 'running' }))
    setLog([`▶ dbt run --select ${models.join(' ')}`])
    try {
      const res = await fetch('/api/dbt/run', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ models }),
      })
      const reader = res.body!.getReader()
      const dec = new TextDecoder()
      let buf = ''
      while (true) {
        const { done, value } = await reader.read()
        if (done) break
        buf += dec.decode(value, { stream: true })
        const parts = buf.split('\n\n')
        buf = parts.pop() ?? ''
        for (const part of parts) {
          const m = part.match(/^data: (.+)$/m)
          if (!m) continue
          const line: string = JSON.parse(m[1])
          if (line === '__done__') break
          setLog(prev => [...prev, line])
        }
      }
      setDbtStatus(prev => ({ ...prev, [key]: 'done' }))
    } catch (e) {
      setDbtStatus(prev => ({ ...prev, [key]: 'error' }))
      setLog(prev => [...prev, `✕ ${e}`])
    }
  }

  const anyDbtRunning = Object.values(dbtStatus).some(s => s === 'running')

  return (
    <div className="modal-overlay" onClick={onClose}>
      <div className="modal modal-wide" onClick={e => e.stopPropagation()} style={{display:'flex', flexDirection:'column', maxHeight:'90vh'}}>
        <div className="modal-header">
          <h2>
            Load Tables — {source.name}
            <span className="text-muted" style={{fontWeight:400}}> · {source.database}</span>
          </h2>
          <button className="btn-icon" onClick={onClose}>✕</button>
        </div>

        <div style={{padding:'12px 24px 8px', borderBottom:'1px solid var(--border)'}}>
          <input
            ref={filterRef}
            className="search-input"
            style={{width:'100%', boxSizing:'border-box'}}
            placeholder="Search tables… (e.g. gin_quotations)"
            value={filter}
            onChange={e => setFilter(e.target.value)}
            onClick={e => e.stopPropagation()}
          />
        </div>

        {fetching ? (
          <p className="empty" style={{padding:'40px 0'}}>Loading table list…</p>
        ) : (
          <div className="table-wrap preview-wrap" style={{flex:1, overflowY:'auto'}}>
            <table className="data-table data-table-sm">
              <thead>
                <tr>
                  <th style={{width:36}}>
                    <input
                      type="checkbox"
                      checked={allVisibleSelected}
                      ref={el => { if (el) el.indeterminate = !allVisibleSelected && someVisibleSelected }}
                      onChange={toggleAllVisible}
                      disabled={anyLoading || anyDbtRunning}
                    />
                  </th>
                  <th>Table</th>
                  <th>Bucket</th>
                  <th style={{width:150}}>Status</th>
                  <th style={{width:160}}></th>
                </tr>
              </thead>
              <tbody>
                {visibleSlice.map(t => {
                  const key = `${t.schema}.${t.table}`
                  const s   = status[key]    ?? { state: 'idle' }
                  const dbt = dbtStatus[key] ?? 'idle'
                  const busy = anyLoading || anyDbtRunning
                  return (
                    <tr key={key} onClick={() => !busy && toggleRow(key)} style={{cursor: busy ? 'default' : 'pointer'}}>
                      <td onClick={e => e.stopPropagation()}>
                        <input type="checkbox" checked={selected.has(key)} onChange={() => toggleRow(key)} disabled={busy} />
                      </td>
                      <td><code>{t.table}</code></td>
                      <td><span className={`badge badge-vol-${t.vol_class}`}>{t.vol_class}</span></td>
                      <td style={{fontSize:12}}>
                        {s.state === 'idle'    && <span className="text-muted">—</span>}
                        {s.state === 'loading' && <span className="text-muted">Loading…</span>}
                        {s.state === 'done'    && (
                          <span>
                            <span style={{color:'var(--success)'}}>✓ {s.rows?.toLocaleString()} rows</span>
                            {dbt === 'running' && <span className="text-muted" style={{marginLeft:6}}>dbt…</span>}
                            {dbt === 'done'    && <span style={{color:'var(--success)', marginLeft:6}}>· dbt ✓</span>}
                            {dbt === 'error'   && <span style={{color:'var(--danger)', marginLeft:6}}>· dbt ✕</span>}
                          </span>
                        )}
                        {s.state === 'error'   && <span style={{color:'var(--danger)', fontSize:11}} title={s.msg}>✕ error</span>}
                      </td>
                      <td onClick={e => e.stopPropagation()} style={{display:'flex', gap:4, padding:'6px 8px'}}>
                        <button
                          className="btn btn-sm btn-primary"
                          disabled={busy}
                          onClick={() => loadOne(t)}
                        >
                          {s.state === 'done' ? 'Reload' : 'Load'}
                        </button>
                        {s.state === 'done' && (
                          <button
                            className="btn btn-sm btn-secondary"
                            disabled={busy}
                            onClick={() => runDbt(t)}
                          >
                            {dbt === 'running' ? 'Running…' : dbt === 'done' ? 'Re-run dbt' : 'Run dbt'}
                          </button>
                        )}
                      </td>
                    </tr>
                  )
                })}
                {visible.length === 0 && (
                  <tr><td colSpan={5} className="empty">No tables match "{filter}"</td></tr>
                )}
                {visible.length > 200 && (
                  <tr><td colSpan={5} className="text-muted" style={{padding:'8px 12px', fontSize:12}}>
                    Showing 200 of {visible.length} — refine your search
                  </td></tr>
                )}
              </tbody>
            </table>
          </div>
        )}

        {log.length > 0 && (
          <div ref={logRef} className="log-output" style={{maxHeight:120, borderTop:'1px solid var(--border)', borderRadius:0}}>
            {log.map((line, i) => (
              <div key={i} className={
                line.startsWith('▶') ? 'log-section' :
                line.includes('✕') || line.includes('error') ? 'log-error' :
                line.includes('✓') ? 'log-success' : ''
              }>{line}</div>
            ))}
          </div>
        )}

        <div className="modal-footer">
          <span className="text-muted">
            {selected.size > 0 ? `${selected.size} selected · ` : ''}{Object.values(status).filter(s => s.state === 'done').length} loaded
          </span>
          <div style={{display:'flex', gap:8, alignItems:'center'}}>
            <label style={{display:'flex', alignItems:'center', gap:6, fontSize:13, color: reset ? '#b91c1c' : '#6b7280', cursor:'pointer', userSelect:'none'}}>
              <input
                type="checkbox"
                checked={reset}
                onChange={e => setReset(e.target.checked)}
                style={{accentColor:'#b91c1c'}}
              />
              Reset (clears existing raw data)
            </label>
            <button className="btn btn-ghost" onClick={onClose}>Close</button>
            {selected.size > 0 && (
              <button
                className="btn btn-primary"
                disabled={anyLoading}
                onClick={loadSelected}
                style={reset ? {background:'#b91c1c', borderColor:'#b91c1c'} : {}}
              >
                {anyLoading ? 'Loading…' : `${reset ? 'Reset & Load' : 'Load'} ${selected.size} table${selected.size !== 1 ? 's' : ''}`}
              </button>
            )}
          </div>
        </div>
      </div>
    </div>
  )
}

function InspectModal({ source, schemas, onClose }: {
  source: Source
  schemas: SourceSchema[]
  onClose: () => void
}) {
  const loading = schemas.length === 0
  const [activeSchema, setActiveSchema] = useState(schemas[0]?.schema ?? '')
  const [expandedTable, setExpandedTable] = useState<string | null>(null)
  const [filter, setFilter] = useState('')
  const [lazyColumns, setLazyColumns] = useState<Record<string, Array<{name:string;type:string}>>>({})
  const [lazyBusy, setLazyBusy] = useState<string | null>(null)

  React.useEffect(() => {
    if (schemas.length && !activeSchema) setActiveSchema(schemas[0].schema)
  }, [schemas.length])

  const schema = schemas.find(s => s.schema === activeSchema) ?? schemas[0]
  const visible = schema?.tables.filter(t => !filter || t.name.includes(filter.toLowerCase())) ?? []

  const toggleTable = async (schemaName: string, t: typeof visible[0]) => {
    const key = `${schemaName}.${t.name}`
    if (expandedTable === key) { setExpandedTable(null); return }
    setExpandedTable(key)
    if (schema?.lazy_columns && !lazyColumns[key]) {
      setLazyBusy(key)
      try {
        const res = await api.sourceColumns(source.name, schemaName, t.name)
        setLazyColumns(prev => ({ ...prev, [key]: res.columns }))
      } catch { /* show nothing */ }
      setLazyBusy(null)
    }
  }

  const getColumns = (schemaName: string, t: typeof visible[0]) => {
    const key = `${schemaName}.${t.name}`
    return schema?.lazy_columns ? (lazyColumns[key] ?? []) : t.columns
  }

  return (
    <div className="modal-overlay" onClick={onClose}>
      <div className="modal modal-wide" onClick={e => e.stopPropagation()}>
        <div className="modal-header">
          <h2>
            {source.name}
            <span className="text-muted" style={{fontWeight:400}}> — {source.type} · {source.database}</span>
          </h2>
          <div style={{display:'flex', gap:8, alignItems:'center'}}>
            {!loading && (
              <input
                className="search-input"
                placeholder="Filter tables…"
                value={filter}
                onChange={e => setFilter(e.target.value)}
                onClick={e => e.stopPropagation()}
              />
            )}
            <button className="btn-icon" onClick={onClose}>✕</button>
          </div>
        </div>

        {loading ? (
          <p className="empty" style={{padding:'40px 0'}}>Connecting to {source.name}…</p>
        ) : (
          <>
            {schemas.length > 1 && (
              <div className="tab-bar" style={{padding:'0 24px', marginBottom:0}}>
                {schemas.map(s => (
                  <button
                    key={s.schema}
                    className={`tab ${activeSchema === s.schema ? 'active' : ''}`}
                    onClick={() => { setActiveSchema(s.schema); setExpandedTable(null) }}
                  >
                    {s.schema} <span className="text-muted" style={{fontSize:11}}>({s.table_count})</span>
                  </button>
                ))}
              </div>
            )}

            <div className="table-wrap preview-wrap">
              <table className="data-table data-table-sm data-table-clickable">
                <thead>
                  <tr><th>Table</th><th>PK</th><th>Columns</th><th>Writes</th><th>Topic bucket</th></tr>
                </thead>
                <tbody>
                  {visible.map(t => {
                    const schemaName = schema?.schema ?? ''
                    const key = `${schemaName}.${t.name}`
                    const open = expandedTable === key
                    const cols = getColumns(schemaName, t)
                    const busy = lazyBusy === key
                    return (
                      <React.Fragment key={key}>
                        <tr onClick={() => toggleTable(schemaName, t)}>
                          <td><code>{t.name}</code></td>
                          <td className="text-muted">{t.pk ?? '—'}</td>
                          <td>{t.col_count}</td>
                          <td>{t.writes.toLocaleString()}</td>
                          <td><span className={`badge badge-vol-${t.vol_class}`}>{t.vol_class}</span></td>
                        </tr>
                        {open && (
                          <tr>
                            <td colSpan={5} style={{padding:0}}>
                              <div className="col-expand">
                                {busy ? <span className="col-chip text-muted">Loading…</span> : cols.map(c => (
                                  <span key={c.name} className="col-chip">
                                    <strong>{c.name}</strong> <em>{c.type}</em>
                                  </span>
                                ))}
                              </div>
                            </td>
                          </tr>
                        )}
                      </React.Fragment>
                    )
                  })}
                </tbody>
              </table>
            </div>

            <div className="modal-footer">
              <span className="text-muted">
                {filter ? `${visible.length} of ${schema?.table_count}` : schema?.table_count} tables
              </span>
              <button className="btn btn-ghost" onClick={onClose}>Close</button>
            </div>
          </>
        )}
      </div>
    </div>
  )
}
