// src/api/api.js
import axios from 'axios'

const API_BASE_URL = import.meta.env.VITE_API_URL || 'http://localhost:8000/api'

const api = axios.create({
  baseURL: API_BASE_URL,
  headers: {
    'Content-Type': 'application/json',
  },
})

// Request interceptor to add token
api.interceptors.request.use(
  (config) => {
    const token = localStorage.getItem('access_token')
    if (token) {
      config.headers.Authorization = `Bearer ${token}`
    }
    return config
  },
  (error) => Promise.reject(error)
)

// Response interceptor to handle token refresh
api.interceptors.response.use(
  (response) => response,
  async (error) => {
    const originalRequest = error.config
    if (error.response?.status === 401 && !originalRequest._retry) {
      originalRequest._retry = true
      try {
        const refreshToken = localStorage.getItem('refresh_token')
        const response = await axios.post(`${API_BASE_URL}/accounts/refresh/`, {
          refresh: refreshToken,
        })
        const { access } = response.data
        localStorage.setItem('access_token', access)
        originalRequest.headers.Authorization = `Bearer ${access}`
        return api(originalRequest)
      } catch (refreshError) {
        localStorage.removeItem('access_token')
        localStorage.removeItem('refresh_token')
        window.location.href = '/login'
        return Promise.reject(refreshError)
      }
    }
    return Promise.reject(error)
  }
)

// Auth APIs
// src/api/api.js - Only the login part
export const authAPI = {
  login: (credentials) => api.post('/accounts/login/', credentials), // credentials has { username, password }
  register: (userData) => api.post('/accounts/register/', userData),
  refresh: (refreshToken) => api.post('/accounts/refresh/', { refresh: refreshToken }),
  getProfile: () => api.get('/accounts/profile/'),
  updateProfile: (data) => api.put('/accounts/profile/', data),
}
// Dashboard API
export const dashboardAPI = {
  getDashboard: () => api.get('/dashboard/'),
}

// Schedule API
export const scheduleAPI = {
  getAll: () => api.get('/schedules/'),
  getById: (id) => api.get(`/schedules/${id}/`),
  create: (data) => api.post('/schedules/', data),
  update: (id, data) => api.put(`/schedules/${id}/`, data),
  delete: (id) => api.delete(`/schedules/${id}/`),
  complete: (id) => api.patch(`/schedules/${id}/complete/`),
}

// Health API
export const healthAPI = {
  getAll: () => api.get('/health/'),
  getById: (id) => api.get(`/health/${id}/`),
  create: (data) => api.post('/health/', data),
  update: (id, data) => api.put(`/health/${id}/`, data),
  delete: (id) => api.delete(`/health/${id}/`),
}

// Meals API
export const mealsAPI = {
  getAll: () => api.get('/meals/'),
  getById: (id) => api.get(`/meals/${id}/`),
  create: (data) => api.post('/meals/', data),
  update: (id, data) => api.put(`/meals/${id}/`, data),
  delete: (id) => api.delete(`/meals/${id}/`),
}

// Water API
export const waterAPI = {
  getAll: () => api.get('/water/'),
  getById: (id) => api.get(`/water/${id}/`),
  create: (data) => api.post('/water/', data),
  update: (id, data) => api.put(`/water/${id}/`, data),
  delete: (id) => api.delete(`/water/${id}/`),
}

export default api