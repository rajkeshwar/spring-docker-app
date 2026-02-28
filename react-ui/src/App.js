import React, { useState, useEffect, useRef } from 'react';
import { BrowserRouter as Router, Routes, Route, Link, Navigate } from 'react-router-dom';
import keycloak from './services/keycloak';
import Dashboard from './components/Dashboard';
import Users from './components/Users';
import Products from './components/Products';
import './App.css';


console.log('Keycloak instance:', keycloak);

function App() {
  const [authenticated, setAuthenticated] = useState(false);
  const [loading, setLoading] = useState(true);
  const [userInfo, setUserInfo] = useState(null);
  const isRun = useRef(false); // Guard to prevent double init

  useEffect(() => {
    // Prevent double initialization in React 18+ Strict Mode
    if (isRun.current) return;
    isRun.current = true;

    keycloak
      .init({ 
        onLoad: 'login-required',
        checkLoginIframe: false,
        pkceMethod: 'S256',
      })
      .then((authenticated) => {
        setAuthenticated(authenticated);
        if (authenticated) {
          keycloak.loadUserInfo().then((userInfo) => {
            setUserInfo(userInfo);
          });
        }
        setLoading(false);
      })
      .catch((error) => {
        console.error('Keycloak initialization failed:', error);
        setLoading(false);
      });

    // Token refresh
    // setInterval(() => {
    //   keycloak.updateToken(70).catch(() => {
    //     console.error('Failed to refresh token');
    //     keycloak.logout();
    //   });
    // }, 60000);
  }, []);

  const handleLogout = () => {
    keycloak.logout();
  };

  if (loading) {
    return (
      <div className="loading">
        <div className="spinner"></div>
        <p>Loading application...</p>
      </div>
    );
  }

  if (!authenticated) {
    return (
      <div className="loading">
        <p>Authenticating...</p>
      </div>
    );
  }

  return (
    <Router>
      <div className="App">
        <nav className="navbar">
          <div className="navbar-brand">
            <h1>My Application</h1>
          </div>
          <ul className="navbar-menu">
            <li><Link to="/">Dashboard</Link></li>
            <li><Link to="/users">Users</Link></li>
            <li><Link to="/products">Products</Link></li>
          </ul>
          <div className="navbar-user">
            <span>Welcome, {userInfo?.preferred_username || 'User'}</span>
            <button onClick={handleLogout} className="btn-logout">Logout</button>
          </div>
        </nav>

    <div style={{ padding: '20px' }}>
      <h1>Authenticated as: {userInfo?.preferred_username}</h1>
      <button onClick={handleLogout} style={{ padding: '10px', cursor: 'pointer' }}>
        Logout from Keycloak
      </button>
      <hr />
      <h3>Token Debug:</h3>
      <code style={{ wordBreak: 'break-all' }}>{keycloak.token}</code>
    </div>

        <main className="main-content">
          <Routes>
            <Route path="/" element={<Dashboard />} />
            <Route path="/users" element={<Users />} />
            <Route path="/products" element={<Products />} />
            <Route path="*" element={<Navigate to="/" replace />} />
          </Routes>
        </main>

        <footer className="footer">
          <p>&copy; 2024 My Application. All rights reserved.</p>
        </footer>
      </div>
    </Router>
  );
}

export default App;