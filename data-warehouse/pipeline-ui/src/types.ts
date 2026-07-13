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
  // Which tenant this source's database belongs to — every (tenant, entity) pair is a
  // fully separate database. Optional: sources with no tenant_id are treated as before.
  tenant_id?: string
  tenant_name?: string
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
  source: string
  landingTable: string
  sourceTable: string
  op: string
  tsMs: number | string
  preview: string
  tenantId?: string
  tenantName?: string
}

export interface Preview {
  columns: string[]
  rows: unknown[][]
}
