// src/pages/Dashboard.jsx
import React, { useState, useEffect } from 'react'
import { motion } from 'framer-motion'
import { useAuth } from '../context/AuthContext'
import { dashboardAPI } from '../api/api'
import ProgressBar from '../components/common/ProgressBar'
import Loader from '../components/common/Loader'
import { FiCalendar, FiHeart, FiCoffee, FiDroplet } from 'react-icons/fi'

const Dashboard = () => {
  const { user } = useAuth()
  const [data, setData] = useState(null)
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    fetchDashboard()
  }, [])

  const fetchDashboard = async () => {
    try {
      const response = await dashboardAPI.getDashboard()
      setData(response.data)
    } catch (error) {
      console.error('Failed to fetch dashboard:', error)
    } finally {
      setLoading(false)
    }
  }

  if (loading) return <Loader />

  const stats = [
    { icon: FiCalendar, label: 'Today\'s Schedule', value: data?.todaySchedules || 0, color: 'primary' },
    { icon: FiHeart, label: 'Health Logs', value: data?.healthLogs || 0, color: 'secondary' },
    { icon: FiCoffee, label: 'Meals Tracked', value: data?.mealsTracked || 0, color: 'orange' },
    { icon: FiDroplet, label: 'Water Intake', value: `${data?.waterIntake || 0}ml`, color: 'blue' },
  ]

  return (
    <div className="space-y-6">
      {/* Welcome Section */}
      <motion.div
        className="bg-gradient-to-br from-primary/10 via-secondary/10 to-blue/10 rounded-3xl p-6 md:p-8 border border-white/30"
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.5 }}
      >
        <div className="flex flex-col md:flex-row justify-between items-start md:items-center gap-4">
          <div>
            <h1 className="text-2xl md:text-3xl font-bold text-dark">
              Good {new Date().getHours() < 12 ? 'Morning' : new Date().getHours() < 18 ? 'Afternoon' : 'Evening'}, {user?.username || 'Mom'}! 🌸
            </h1>
            <p className="text-gray-500 mt-1">Week {user?.pregnancy_week || 'N/A'} • {user?.due_date ? `${Math.ceil((new Date(user.due_date) - new Date()) / (1000 * 60 * 60 * 24))} days to go` : 'Welcome!'}</p>
          </div>
          <div className="bg-white/50 backdrop-blur-sm rounded-2xl px-6 py-3 text-center">
            <span className="text-2xl">🥭</span>
            <p className="text-xs text-gray-500">Baby Size</p>
            <p className="font-semibold text-primary">Mango</p>
          </div>
        </div>
      </motion.div>

      {/* Stats Grid */}
      <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
        {stats.map((stat, index) => (
          <motion.div
            key={index}
            className="bg-white rounded-2xl p-4 shadow-md hover:shadow-lg transition-shadow"
            initial={{ opacity: 0, y: 20 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ delay: index * 0.1 }}
          >
            <div className={`w-10 h-10 rounded-xl bg-${stat.color}/10 flex items-center justify-center mb-2`}>
              <stat.icon className={`text-${stat.color} text-xl`} />
            </div>
            <p className="text-sm text-gray-500">{stat.label}</p>
            <p className="text-xl font-bold text-dark">{stat.value}</p>
          </motion.div>
        ))}
      </div>

      {/* Progress Section */}
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
        <motion.div
          className="card"
          initial={{ opacity: 0, x: -20 }}
          animate={{ opacity: 1, x: 0 }}
          transition={{ delay: 0.2 }}
        >
          <h3 className="font-semibold text-dark mb-4">Pregnancy Progress</h3>
          <ProgressBar 
            value={user?.pregnancy_week || 0} 
            max={40} 
            color="primary" 
            label={`Week ${user?.pregnancy_week || 0} of 40`}
          />
          <div className="mt-4 grid grid-cols-2 gap-4">
            <div className="bg-primary/5 rounded-xl p-3 text-center">
              <p className="text-xs text-gray-500">Due Date</p>
              <p className="font-semibold text-dark">{user?.due_date ? new Date(user.due_date).toLocaleDateString() : 'N/A'}</p>
            </div>
            <div className="bg-secondary/5 rounded-xl p-3 text-center">
              <p className="text-xs text-gray-500">Days Left</p>
              <p className="font-semibold text-dark">{user?.due_date ? Math.ceil((new Date(user.due_date) - new Date()) / (1000 * 60 * 60 * 24)) : 'N/A'}</p>
            </div>
          </div>
        </motion.div>

        <motion.div
          className="card"
          initial={{ opacity: 0, x: 20 }}
          animate={{ opacity: 1, x: 0 }}
          transition={{ delay: 0.3 }}
        >
          <h3 className="font-semibold text-dark mb-4">Today's Health Summary</h3>
          <div className="space-y-3">
            <div className="flex justify-between items-center">
              <span className="text-gray-600">Water Intake</span>
              <span className="font-medium text-dark">1.2L / 3L</span>
            </div>
            <ProgressBar value={1200} max={3000} color="blue" size="sm" />
            <div className="flex justify-between items-center">
              <span className="text-gray-600">Meals Logged</span>
              <span className="font-medium text-dark">2 / 3</span>
            </div>
            <ProgressBar value={2} max={3} color="orange" size="sm" />
            <div className="flex justify-between items-center">
              <span className="text-gray-600">Checkups</span>
              <span className="font-medium text-dark">1 / 2</span>
            </div>
            <ProgressBar value={1} max={2} color="green" size="sm" />
          </div>
        </motion.div>
      </div>

      {/* Quick Actions */}
      <motion.div
        className="card"
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ delay: 0.4 }}
      >
        <h3 className="font-semibold text-dark mb-4">Quick Actions</h3>
        <div className="grid grid-cols-2 md:grid-cols-4 gap-3">
          {[
            { icon: '💊', label: 'Add Medicine', color: 'primary' },
            { icon: '🍽️', label: 'Log Meal', color: 'orange' },
            { icon: '💧', label: 'Log Water', color: 'blue' },
            { icon: '🏃', label: 'Log Exercise', color: 'green' },
          ].map((action, index) => (
            <motion.button
              key={index}
              className={`p-4 rounded-2xl bg-${action.color}/10 hover:bg-${action.color}/20 transition-colors text-center`}
              whileHover={{ scale: 1.05 }}
              whileTap={{ scale: 0.95 }}
            >
              <div className="text-3xl mb-1">{action.icon}</div>
              <p className="text-sm font-medium text-dark">{action.label}</p>
            </motion.button>
          ))}
        </div>
      </motion.div>

      {/* Recent Activity */}
      <motion.div
        className="card"
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ delay: 0.5 }}
      >
        <h3 className="font-semibold text-dark mb-4">Recent Activity</h3>
        <div className="space-y-3">
          {[1, 2, 3].map((_, index) => (
            <div key={index} className="flex items-center gap-3 p-3 bg-gray-50 rounded-xl">
              <div className="w-2 h-2 bg-primary rounded-full" />
              <div className="flex-1">
                <p className="text-sm font-medium text-dark">Logged meal - Breakfast</p>
                <p className="text-xs text-gray-500">2 hours ago</p>
              </div>
            </div>
          ))}
        </div>
      </motion.div>
    </div>
  )
}

export default Dashboard