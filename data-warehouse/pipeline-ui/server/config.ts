import path from 'path'
import { fileURLToPath } from 'url'

const __dirname = path.dirname(fileURLToPath(import.meta.url))
// In dev: __dirname is pipeline-ui/server → go up two levels to repo root
// In Docker: WORKSPACE env var is set explicitly
const WORKSPACE = process.env.WORKSPACE ?? path.resolve(__dirname, '../../')

export const cfg = {
  port:           Number(process.env.PORT ?? 5001),
  debeziumUrl:    process.env.DEBEZIUM_URL    ?? 'http://localhost:8083',
  clickhouseUrl:  process.env.CLICKHOUSE_URL  ?? 'http://localhost:8123',
  kafkaUiUrl:     process.env.KAFKA_UI_URL    ?? 'http://localhost:8080',
  workspace:      WORKSPACE,
  sourcesFile:    path.join(WORKSPACE, 'generator/sources.yml'),
  generator:      path.join(WORKSPACE, 'generator/generate.py'),
  generatedDir:   path.join(WORKSPACE, 'generated'),
  dbtDir:         path.join(WORKSPACE, 'dbt'),
  pgHost:         process.env.PG_HOST     ?? 'localhost',
  pgPort:         Number(process.env.PG_PORT ?? 5432),
  pgUser:         process.env.PG_USER     ?? 'postgres',
  pgPassword:     process.env.PG_PASSWORD ?? 'postgres',
  pgDatabase:     process.env.PG_DB       ?? 'insurance',
}
