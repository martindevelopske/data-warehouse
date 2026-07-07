import express from 'express'
import { fileURLToPath } from 'url'
import { dirname, join } from 'path'
import routes from './routes.js'
import { cfg } from './config.js'

const __dirname = dirname(fileURLToPath(import.meta.url))
const app = express()

app.use(express.json())
app.use('/api', routes)

if (process.env.NODE_ENV === 'production') {
  const dist = join(__dirname, '../dist')
  app.use(express.static(dist))
  app.get('*', (_req, res) => res.sendFile(join(dist, 'index.html')))
}

app.listen(cfg.port, () => console.log(`Pipeline UI on http://localhost:${cfg.port}`))
