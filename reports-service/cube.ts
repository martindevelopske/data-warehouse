import { createHmac } from 'crypto'

const CUBE_URL    = process.env.CUBE_URL    ?? 'http://localhost:4000'
const CUBE_SECRET = process.env.CUBE_SECRET ?? 'gib-warehouse-dev-secret-2024'

// HS256 JWT signed with the Cube API secret — no external deps needed.
function cubeToken(): string {
  const b64 = (s: string) => Buffer.from(s).toString('base64url')
  const header  = b64(JSON.stringify({ alg: 'HS256', typ: 'JWT' }))
  const payload = b64(JSON.stringify({ iat: Math.floor(Date.now() / 1000) }))
  const sig = createHmac('sha256', CUBE_SECRET)
    .update(`${header}.${payload}`)
    .digest('base64url')
  return `${header}.${payload}.${sig}`
}

export interface CubeQuery {
  measures?: string[]
  dimensions?: string[]
  timeDimensions?: Array<{
    dimension: string
    granularity?: 'day' | 'week' | 'month' | 'quarter' | 'year'
    dateRange?: string | [string, string]
  }>
  filters?: Array<{ member: string; operator: string; values: string[] }>
  order?: Record<string, 'asc' | 'desc'>
  limit?: number
}

export interface CubeResult {
  data: Record<string, unknown>[]
  annotation?: Record<string, unknown>
}

export async function cubeLoad(query: CubeQuery): Promise<CubeResult> {
  const res = await fetch(`${CUBE_URL}/cubejs-api/v1/load`, {
    method:  'POST',
    headers: {
      'Content-Type': 'application/json',
      Authorization: `Bearer ${cubeToken()}`,
    },
    body: JSON.stringify({ query }),
  })
  if (!res.ok) {
    const text = await res.text()
    throw new Error(`Cube error ${res.status}: ${text}`)
  }
  return res.json() as Promise<CubeResult>
}

// Convenience: query and return just the data array.
export async function cubeData(query: CubeQuery): Promise<Record<string, unknown>[]> {
  const result = await cubeLoad(query)
  return result.data
}
