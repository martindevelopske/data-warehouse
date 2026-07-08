import express from 'express'
import { fileURLToPath } from 'url'
import { dirname, join } from 'path'
import { request as httpRequest } from 'http'
import { URL } from 'url'
import routes from './routes.js'
import { cfg } from './config.js'

const __dirname = dirname(fileURLToPath(import.meta.url))
const app = express()

app.use(express.json())
app.use('/api', routes)

// Proxy /kafka-ui/* → Kafka UI container (must be before the SPA catch-all)
app.use('/kafka-ui', (req, res) => {
  const target = new URL(cfg.kafkaUiUrl)
  const qs = req.url.includes('?') ? req.url.slice(req.url.indexOf('?')) : ''
  const options = {
    hostname: target.hostname,
    port:     Number(target.port) || 8080,
    path:     `/kafka-ui${req.path === '/' ? '' : req.path}${qs}`,
    method:   req.method,
    headers:  { ...req.headers, host: target.host },
  }
  const proxy = httpRequest(options, proxyRes => {
    const headers = { ...proxyRes.headers }
    delete headers['x-frame-options']
    delete headers['content-security-policy']
    res.writeHead(proxyRes.statusCode ?? 502, headers)
    proxyRes.pipe(res, { end: true })
  })
  proxy.on('error', e => res.status(502).send('Proxy error: ' + e.message))
  req.pipe(proxy, { end: true })
})

if (process.env.NODE_ENV === 'production') {
  const dist = join(__dirname, '../dist')
  app.use(express.static(dist))
  app.get('*', (_req, res) => res.sendFile(join(dist, 'index.html')))
}

app.listen(cfg.port, () => console.log(`Pipeline UI on http://localhost:${cfg.port}`))
