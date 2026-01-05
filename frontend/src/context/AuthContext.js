import React, { createContext, useState, useContext, useEffect, useRef } from 'react';
import axios from 'axios';

const AuthContext = createContext();

export const useAuth = () => {
  const context = useContext(AuthContext);
  if (!context) {
    throw new Error('useAuth must be used within an AuthProvider');
  }
  return context;
};

export const AuthProvider = ({ children }) => {
  const [user, setUser] = useState(null);
  const [loading, setLoading] = useState(true);
  const [isAuthenticated, setIsAuthenticated] = useState(false);

  // Create axios instance - use relative URLs to leverage React proxy
  // This avoids CORS/CSRF issues by making requests appear same-origin
  const axiosInstance = useRef(
    axios.create({
      baseURL: '', // Use relative URLs - React proxy will forward to Django
      withCredentials: true,
      xsrfCookieName: 'csrftoken',
      xsrfHeaderName: 'X-CSRFToken',
    })
  ).current;

  // Get CSRF token from API
  const getCsrfToken = async () => {
    try {
      const response = await axiosInstance.get('/api/auth/csrf/');
      // Set the CSRF token in axios headers
      axiosInstance.defaults.headers.common['X-CSRFToken'] = response.data.csrfToken;
      // Also try to get it from cookies
      const cookies = document.cookie.split(';');
      const csrfCookie = cookies.find(cookie => cookie.trim().startsWith('csrftoken='));
      if (csrfCookie) {
        const token = csrfCookie.split('=')[1];
        axiosInstance.defaults.headers.common['X-CSRFToken'] = token;
      }
      return response.data.csrfToken || axiosInstance.defaults.headers.common['X-CSRFToken'];
    } catch (error) {
      console.error('Failed to get CSRF token:', error);
      // Try to get from cookies as fallback
      const cookies = document.cookie.split(';');
      const csrfCookie = cookies.find(cookie => cookie.trim().startsWith('csrftoken='));
      if (csrfCookie) {
        const token = csrfCookie.split('=')[1];
        axiosInstance.defaults.headers.common['X-CSRFToken'] = token;
        return token;
      }
      return null;
    }
  };

  const checkAuth = async () => {
    try {
      const response = await axiosInstance.get('/api/auth/user/');
      setUser(response.data);
      setIsAuthenticated(true);
    } catch (error) {
      setUser(null);
      setIsAuthenticated(false);
    } finally {
      setLoading(false);
    }
  };

  const login = async (username, password) => {
    try {
      await getCsrfToken();
      const response = await axiosInstance.post('/api/auth/login/', {
        username,
        password,
      });
      setUser(response.data.user);
      setIsAuthenticated(true);
      return { success: true, data: response.data };
    } catch (error) {
      return {
        success: false,
        error: error.response?.data || { message: 'Login failed' }
      };
    }
  };

  const signup = async (userData) => {
    try {
      await getCsrfToken();
      const response = await axiosInstance.post('/api/auth/register/', userData);
      setUser(response.data.user);
      setIsAuthenticated(true);
      return { success: true, data: response.data };
    } catch (error) {
      return {
        success: false,
        error: error.response?.data || { message: 'Signup failed' }
      };
    }
  };

  const logout = async () => {
    try {
      await getCsrfToken();
      await axiosInstance.post('/api/auth/logout/');
      setUser(null);
      setIsAuthenticated(false);
      return { success: true };
    } catch (error) {
      // Even if logout fails, clear local state
      setUser(null);
      setIsAuthenticated(false);
      return { success: true };
    }
  };

  // Initialize on mount
  useEffect(() => {
    const initialize = async () => {
      await getCsrfToken();
      await checkAuth();
    };
    initialize();
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  const value = {
    user,
    isAuthenticated,
    loading,
    login,
    signup,
    logout,
    checkAuth,
  };

  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>;
};
