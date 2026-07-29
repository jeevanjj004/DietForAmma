// src/App.jsx
import React from 'react'
import { BrowserRouter as Router, Routes, Route, Navigate } from 'react-router-dom'
import { AuthProvider } from './context/AuthContext'
import ProtectedRoute from './components/ProtectedRoute'
import MainLayout from './components/layout/MainLayout'
import Login from './pages/Login'
import Dashboard from './pages/Dashboard'
import Schedule from './pages/Schedule'
import AddSchedule from './pages/AddSchedule'
import Profile from './pages/Profile'
import Health from './pages/Health'
import Meals from './pages/Meals'
import Water from './pages/Water'
import Notifications from './pages/Notifications'

function App() {
  return (
    <Router>
      <AuthProvider>
        <Routes>
          <Route path="/login" element={<Login />} />
          <Route
            path="/"
            element={
              <ProtectedRoute>
                <MainLayout />
              </ProtectedRoute>
            }
          >
            <Route index element={<Navigate to="/dashboard" replace />} />
            <Route path="dashboard" element={<Dashboard />} />
            <Route path="schedule" element={<Schedule />} />
            <Route path="schedule/add" element={<AddSchedule />} />
            <Route path="schedule/edit/:id" element={<AddSchedule />} />
            <Route path="profile" element={<Profile />} />
            <Route path="health" element={<Health />} />
            <Route path="meals" element={<Meals />} />
            <Route path="water" element={<Water />} />
            <Route path="notifications" element={<Notifications />} />
          </Route>
        </Routes>
      </AuthProvider>
    </Router>
  )
}

export default App