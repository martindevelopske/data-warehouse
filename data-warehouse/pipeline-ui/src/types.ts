export interface Source {
  name: string
  type: 'postgres' | 'mysql' | 'oracle' | 'sqlserver'
  host: string
  connector_host?: string
  introspect_host?: string
  port: number
  database: string
  user: string
  password: string
  schemas: string[]
  extra?: Record<string, string>
}

export interface Status {
  sources: number
  connectors: { running: number; total: number }
  topics: number
  totalRows: number
}

export interface ConnectorInfo {
  status: {
    name: string
    connector: { state: 'RUNNING' | 'FAILED' | 'PAUSED' | 'UNASSIGNED'; worker_id: string }
    tasks: Array<{ id: number; state: string; trace?: string }>
  }
}

export interface Table {
  database: string
  name: string
  engine: string
  rows: number
  size: string
  bytes: number
}

export interface LoadableTable {
  schema: string
  table: string
  vol_class: 'high' | 'medium' | 'low' | 'reference'
  ch_table: string
}

export interface SourceSchema {
  schema: string
  table_count: number
  lazy_columns: boolean
  tables: Array<{
    name: string
    pk: string | null
    col_count: number
    columns: Array<{ name: string; type: string }>
    writes: number
    vol_class: string
  }>
}

export interface Topic {
  table: string
  topic: string
  consumerGroup: string
}

export interface Event {
  landingTable: string
  sourceTable: string
  op: string
  tsMs: number | string
  preview: string
}

export interface Preview {
  columns: string[]
  rows: unknown[][]
}

export interface Policy {
  policy_id:      number
  client_id:      number
  status:         string
  premium:        string | number
  effective_date: string
  created_at:     string
  ts_ms?:         number
}

export interface PoliciesResponse {
  source: 'mart' | 'postgres'
  rows:   Policy[]
}

export interface PolicyVersion {
  found:          boolean
  ts_ms:          number
  status?:        string
  effective_date?: string
}
