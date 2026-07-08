import { NavLink } from 'react-router-dom'
import { useNotifications } from '../context/Notifications'

const NAV = [
  { to: '/',               label: 'Dashboard',      icon: '◈' },
  { to: '/sources',        label: 'Sources',        icon: '⬡' },
  { to: '/connectors',     label: 'Connectors',     icon: '⇆' },
  { to: '/warehouse',      label: 'Warehouse',      icon: '▦' },
  { to: '/policies',       label: 'Policies',       icon: '◎', divider: true },
  { to: '/notifications',  label: 'Notifications',  icon: '◉' },
  { to: '/query',          label: 'Query',          icon: '⌨', divider: true },
  { to: '/kafka',          label: 'Kafka UI',       icon: '⚡' },
]

export default function Sidebar() {
  const { notifications } = useNotifications()
  const inflight = notifications.filter(n => n.phase === 'waiting').length

  return (
    <aside className="sidebar">
      <div className="sidebar-logo">
        <span className="logo-icon">◈</span>
        <span className="logo-text">Pipeline<br /><em>Admin</em></span>
      </div>

      <nav className="sidebar-nav">
        {NAV.map(item => (
          <div key={item.to}>
            {item.divider && <div className="nav-divider" />}
            <NavLink
              to={item.to}
              end={item.to === '/'}
              className={({ isActive }) => `nav-item${isActive ? ' active' : ''}`}
            >
              <span className="nav-icon">{item.icon}</span>
              <span style={{ flex: 1 }}>{item.label}</span>
              {item.to === '/notifications' && inflight > 0 && (
                <span className="nav-badge">{inflight}</span>
              )}
            </NavLink>
          </div>
        ))}
      </nav>

      <div className="sidebar-footer">
        <span className="version">v1.0 · POC</span>
      </div>
    </aside>
  )
}
