import { createClient } from '@clickhouse/client'

export const ch = createClient({
  url: 'http://localhost:8123',
})

export async function query<T = Record<string, unknown>>(sql: string): Promise<T[]> {
  const result = await ch.query({ query: sql, format: 'JSONEachRow' })
  return result.json<T>()
}
