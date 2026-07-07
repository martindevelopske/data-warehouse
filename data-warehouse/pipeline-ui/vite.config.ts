import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

const stripFrameHeaders = (proxy: import('http').Server) => {
  (proxy as any).on('proxyRes', (proxyRes: import('http').IncomingMessage) => {
    delete proxyRes.headers['x-frame-options']
    delete proxyRes.headers['content-security-policy']
  })
}

export default defineConfig({
  plugins: [react()],
  server: {
    port: 5173,
    proxy: {
      '/api': { target: 'http://localhost:5001', proxyTimeout: 600_000, timeout: 600_000 },
      // Kafka UI served from /kafka-ui/ context path (set SERVER_SERVLET_CONTEXT_PATH=/kafka-ui in docker)
      '/kafka-ui': {
        target: 'http://localhost:8080',
        changeOrigin: true,
        configure: stripFrameHeaders,
      },
      // ClickHouse Play — no X-Frame-Options, proxy for consistency
      '/clickhouse-play': {
        target: 'http://localhost:8123',
        changeOrigin: true,
        rewrite: (path) => path.replace(/^\/clickhouse-play/, '/play'),
        configure: stripFrameHeaders,
      },
    },
  },
})
