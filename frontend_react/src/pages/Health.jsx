// src/pages/Health.jsx
import React, { useState, useEffect } from 'react'
import { motion } from 'framer-motion'
import { healthAPI } from '../api/api'
import Loader from '../components/common/Loader'
import EmptyState from '../components/common/EmptyState'
import { LineChart, Line, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer } from 'recharts'
import { FiPlus, FiActivity, FiHeart, FiDroplet, FiBattery, FiEdit2 } from 'react-icons/fi'

const Health = () => {
  const [logs, setLogs] = useState([])
  const [loading, setLoading] = useState(true)
  const [showForm, setShowForm] = useState(false)
  const [formData, setFormData] = useState({
    weight: '',
    blood_pressure: '',
    blood_sugar: '',
    baby_kicks: '',
    symptoms: '',
    notes: '',
  })

  useEffect(() => {
    fetchHealthLogs()
  }, [])

  const fetchHealthLogs = async () => {
    try {
      const response = await healthAPI.getAll()
      setLogs(response.data)
    } catch (error) {
      console.error('Failed to fetch health logs:', error)
    } finally {
      setLoading(false)
    }
  }

  const handleSubmit = async (e) => {
    e.preventDefault()
    try {
      await healthAPI.create(formData)
      setFormData({
        weight: '',
        blood_pressure: '',
        blood_sugar: '',
        baby_kicks: '',
        symptoms: '',
        notes: '',
      })
      setShowForm(false)
      fetchHealthLogs()
    } catch (error) {
      console.error('Failed to create health log:', error)
    }
  }

  const handleChange = (e) => {
    const { name, value } = e.target
    setFormData(prev => ({ ...prev, [name]: value }))
  }

  if (loading) return <Loader />

  // Sample chart data
  const chartData = logs.slice(-7).map(log => ({
    date: new Date(log.created_at).toLocaleDateString(),
    weight: log.weight || 0,
  }))

  const stats = [
    { icon: FiHeart, label: 'Avg Weight', value: logs.length > 0 ? `${logs.reduce((acc, log) => acc + (log.weight || 0), 0) / logs.length} kg` : 'N/A', color: 'red' },
    { icon: FiActivity, label: 'Total Logs', value: logs.length, color: 'blue' },
    { icon: FiDroplet, label: 'Blood Sugar', value: logs.length > 0 ? `${logs[logs.length - 1].blood_sugar || 'N/A'} mg/dL` : 'N/A', color: 'green' },
    { icon: FiBattery, label: 'Baby Kicks', value: logs.length > 0 ? logs[logs.length - 1].baby_kicks || 'N/A' : 'N/A', color: 'orange' },
  ]

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4">
        <div>
          <h1 className="text-2xl font-bold text-dark">Health Logs</h1>
          <p className="text-gray-500">Track your health metrics daily</p>
        </div>
        <button
          onClick={() => setShowForm(!showForm)}
          className="btn-primary inline-flex items-center gap-2"
        >
          <FiPlus />
          Log Health
        </button>
      </div>

      {/* Stats */}
      <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
        {stats.map((stat, index) => (
          <motion.div
            key={index}
            className="bg-white rounded-2xl p-4 shadow-md"
            initial={{ opacity: 0, y: 20 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ delay: index * 0.1 }}
          >
            <div className={`w-10 h-10 rounded-xl bg-${stat.color}/10 flex items-center justify-center mb-2`}>
              <stat.icon className={`text-${stat.color} text-xl`} />
            </div>
            <p className="text-xs text-gray-500">{stat.label}</p>
            <p className="font-semibold text-dark">{stat.value}</p>
          </motion.div>
        ))}
      </div>

      {/* Form */}
      {showForm && (
        <motion.div
          className="card"
          initial={{ opacity: 0, y: -20 }}
          animate={{ opacity: 1, y: 0 }}
          exit={{ opacity: 0, y: -20 }}
        >
          <h3 className="font-semibold text-dark mb-4">Log Health Data</h3>
          <form onSubmit={handleSubmit} className="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
              <label className="label">Weight (kg)</label>
              <input
                type="number"
                name="weight"
                value={formData.weight}
                onChange={handleChange}
                className="input-field"
                step="0.1"
              />
            </div>
            <div>
              <label className="label">Blood Pressure</label>
              <input
                type="text"
                name="blood_pressure"
                value={formData.blood_pressure}
                onChange={handleChange}
                className="input-field"
                placeholder="e.g., 120/80"
              />
            </div>
            <div>
              <label className="label">Blood Sugar (mg/dL)</label>
              <input
                type="number"
                name="blood_sugar"
                value={formData.blood_sugar}
                onChange={handleChange}
                className="input-field"
              />
            </div>
            <div>
              <label className="label">Baby Kicks</label>
              <input
                type="number"
                name="baby_kicks"
                value={formData.baby_kicks}
                onChange={handleChange}
                className="input-field"
                placeholder="Number of kicks"
              />
            </div>
            <div className="md:col-span-2">
              <label className="label">Symptoms</label>
              <input
                type="text"
                name="symptoms"
                value={formData.symptoms}
                onChange={handleChange}
                className="input-field"
                placeholder="Any symptoms you're experiencing"
              />
            </div>
            <div className="md:col-span-2">
              <label className="label">Notes</label>
              <textarea
                name="notes"
                value={formData.notes}
                onChange={handleChange}
                className="input-field resize-none"
                rows="2"
                placeholder="Additional notes..."
              />
            </div>
            <div className="md:col-span-2 flex gap-3">
              <button type="submit" className="btn-primary flex-1">
                Save Log
              </button>
              <button
                type="button"
                onClick={() => setShowForm(false)}
                className="btn-outline flex-1"
              >
                Cancel
              </button>
            </div>
          </form>
        </motion.div>
      )}

      {/* Chart */}
      {chartData.length > 0 && (
        <motion.div
          className="card"
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          transition={{ delay: 0.2 }}
        >
          <h3 className="font-semibold text-dark mb-4">Weight Trend</h3>
          <div className="h-64">
            <ResponsiveContainer width="100%" height="100%">
              <LineChart data={chartData}>
                <CartesianGrid strokeDasharray="3 3" stroke="#f0f0f0" />
                <XAxis dataKey="date" />
                <YAxis />
                <Tooltip />
                <Line type="monotone" dataKey="weight" stroke="#F48FB1" strokeWidth={2} dot={{ fill: '#F48FB1' }} />
              </LineChart>
            </ResponsiveContainer>
          </div>
        </motion.div>
      )}

      {/* Logs List */}
      {logs.length === 0 ? (
        <EmptyState
          icon="❤️"
          title="No health logs yet"
          description="Start tracking your health today for a healthier pregnancy."
          actionText="Log Health"
        />
      ) : (
        <div className="space-y-3">
          {logs.slice(0, 5).map((log, index) => (
            <motion.div
              key={log.id}
              className="bg-white rounded-2xl p-4 shadow-md hover:shadow-lg transition-shadow"
              initial={{ opacity: 0, x: -20 }}
              animate={{ opacity: 1, x: 0 }}
              transition={{ delay: index * 0.05 }}
            >
              <div className="flex justify-between items-start">
                <div>
                  <p className="text-sm text-gray-500">
                    {new Date(log.created_at).toLocaleDateString()} • {new Date(log.created_at).toLocaleTimeString()}
                  </p>
                  <div className="flex flex-wrap gap-3 mt-2">
                    {log.weight && <span className="text-sm">⚖️ {log.weight}kg</span>}
                    {log.blood_pressure && <span className="text-sm">❤️ {log.blood_pressure}</span>}
                    {log.blood_sugar && <span className="text-sm">🩸 {log.blood_sugar}mg/dL</span>}
                    {log.baby_kicks && <span className="text-sm">👶 {log.baby_kicks} kicks</span>}
                  </div>
                  {log.symptoms && <p className="text-sm text-gray-600 mt-1">📝 {log.symptoms}</p>}
                </div>
                <button className="p-2 rounded-lg hover:bg-primary/10 transition-colors text-gray-400 hover:text-primary">
                  <FiEdit2 />
                </button>
              </div>
            </motion.div>
          ))}
        </div>
      )}
    </div>
  )
}

export default Health