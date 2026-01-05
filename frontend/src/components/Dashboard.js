import React from 'react';
import { useAuth } from '../context/AuthContext';
import { useNavigate } from 'react-router-dom';
import './Dashboard.css';

const Dashboard = () => {
  const { user, logout } = useAuth();
  const navigate = useNavigate();

  const handleLogout = async () => {
    await logout();
    navigate('/login');
  };

  return (
    <div className="dashboard-container">
      <div className="dashboard-card">
        <div className="dashboard-header">
          <h1>Dashboard</h1>
          <button onClick={handleLogout} className="logout-button">
            Logout
          </button>
        </div>

        <div className="dashboard-content">
          <div className="welcome-section">
            <h2>Welcome, {user?.first_name || user?.username || 'User'}!</h2>
            <p>You have successfully logged in to your account.</p>
          </div>

          <div className="user-info">
            <h3>Your Information</h3>
            <div className="info-item">
              <strong>Username:</strong> {user?.username}
            </div>
            {user?.email && (
              <div className="info-item">
                <strong>Email:</strong> {user?.email}
              </div>
            )}
            {(user?.first_name || user?.last_name) && (
              <div className="info-item">
                <strong>Name:</strong> {user?.first_name} {user?.last_name}
              </div>
            )}
            <div className="info-item">
              <strong>User ID:</strong> {user?.id}
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};

export default Dashboard;

