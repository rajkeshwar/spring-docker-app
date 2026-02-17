import React from 'react';
import './Dashboard.css';

function Dashboard() {
  return (
    <div className="dashboard">
      <h2>Dashboard</h2>
      <div className="dashboard-grid">
        <div className="dashboard-card">
          <h3>Welcome</h3>
          <p>This is your application dashboard. Use the navigation menu to access different sections.</p>
        </div>
        <div className="dashboard-card">
          <h3>Users</h3>
          <p>Manage user accounts and permissions.</p>
        </div>
        <div className="dashboard-card">
          <h3>Products</h3>
          <p>Browse and manage your product catalog.</p>
        </div>
        <div className="dashboard-card">
          <h3>Statistics</h3>
          <p>View application statistics and metrics.</p>
        </div>
      </div>
    </div>
  );
}

export default Dashboard;