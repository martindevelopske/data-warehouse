import type { Source, Status, ConnectorInfo, Table, Topic, Event, Preview, SourceSchema, LoadableTable } from './types'

async function req<T>(path: string, opts?: RequestInit): Promise<T> {
  const res = await fetch(`/api${path}`, { headers: { 'Content-Type': 'application/json' }, ...opts })
  if (!res.ok) throw new Error(await res.text())
  return res.json()
}

export const api = {
  status:            ()                      => req<Status>('/status'),
  sources:           ()                      => req<Source[]>('/sources'),
  addSource:         (s: Source)             => req<Source>('/sources', { method: 'POST', body: JSON.stringify(s) }),
  updateSource:      (name: string, s: Source) => req<Source>(`/sources/${name}`, { method: 'PUT', body: JSON.stringify(s) }),
  deleteSource:      (name: string)          => req<void>(`/sources/${name}`, { method: 'DELETE' }),
  inspectSource:     (name: string)                                => req<SourceSchema[]>(`/sources/${name}/inspect`, { method: 'POST' }),
  loadableTables:    (name: string)                                => req<LoadableTable[]>(`/sources/${name}/loadable-tables`),
  bulkLoad:          (name: string, tables: string[])             => req<void>(`/sources/${name}/bulk-load`, { method: 'POST', body: JSON.stringify({ tables }) }),
  sourceColumns:     (name: string, schema: string, table: string) => req<{ columns: Array<{name:string;type:string}>; pk: string }>(`/sources/${name}/columns`, { method: 'POST', body: JSON.stringify({ schema, table }) }),
  apply:             ()                      => req<{ ok: boolean; log: string[] }>('/apply', { method: 'POST' }),
  dbtRun:            (models?: string[])      => req<void>('/dbt/run', { method: 'POST', body: JSON.stringify({ models: models ?? [] }) }),
  connectors:        ()                      => req<Record<string, ConnectorInfo>>('/connectors'),
  restartConnector:  (name: string)          => req<void>(`/connectors/${name}/restart`, { method: 'POST' }),
  deleteConnector:   (name: string)          => req<void>(`/connectors/${name}`, { method: 'DELETE' }),
  tables:            ()                      => req<Table[]>('/tables'),
  previewTable:      (db: string, t: string) => req<Preview>(`/tables/${db}/${t}/preview`),
  topics:            ()                      => req<Topic[]>('/topics'),
  recentEvents:      ()                      => req<Event[]>('/events/recent'),
}
