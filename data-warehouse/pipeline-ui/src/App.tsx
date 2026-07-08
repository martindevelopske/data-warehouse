import { Routes, Route, Navigate } from 'react-router-dom'
import Sidebar from './components/Sidebar'
import Dashboard from './pages/Dashboard'
import Sources from './pages/Sources'
import Connectors from './pages/Connectors'
import Warehouse from './pages/Warehouse'
import Query from './pages/Query'
import Policies from './pages/Policies'
import Notifications from './pages/Notifications'

export default function App() {
  return (
    <div className="layout">
      <Sidebar />
      <main className="content">
        <Routes>
          <Route path="/"           element={<Dashboard />} />
          <Route path="/sources"    element={<Sources />} />
          <Route path="/connectors" element={<Connectors />} />
          <Route path="/warehouse"  element={<Warehouse />} />
          <Route path="/query"      element={<Query />} />
          <Route path="/policies"       element={<Policies />} />
          <Route path="/notifications"  element={<Notifications />} />
          <Route path="/kafka"      element={<EmbedPage title="Kafka UI" src="/kafka-ui" direct="http://localhost:8080/kafka-ui" />} />
          <Route path="*"           element={<Navigate to="/" replace />} />
        </Routes>
      </main>
    </div>
  )
}

function EmbedPage({ title, src, direct }: { title: string; src: string; direct: string }) {
  return (
    <div className="embed-page">
      <div className="page-header">
        <h1>{title}</h1>
        <a href={direct} target="_blank" rel="noreferrer" className="btn btn-ghost">
          Open in new tab ↗
        </a>
      </div>
      <iframe src={src} title={title} className="embed-frame" />
    </div>
  )
}
