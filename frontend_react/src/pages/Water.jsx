// src/pages/Water.jsx
import React, { useState, useEffect } from 'react'
import { motion, AnimatePresence } from 'framer-motion'
import { waterAPI } from '../api/api'
import ProgressBar from '../components/common/ProgressBar'
import Loader from '../components/common/Loader'
import EmptyState from '../components/common/EmptyState'
import { FiPlus, FiDroplet, FiClock } from 'react-icons/fi'

const Water = () => {
  const [logs, setLogs] = useState([])
  const [loading, setLoading] = useState(true)
  const [totalIntake, setTotalIntake] = useState(0)
  const dailyGoal = 3000 // 3L

  useEffect(() => {
    fetchWaterLogs()
  }, [])

  const fetchWaterLogs = async () => {
    try {
      const response = await waterAPI.getAll()
      setLogs(response.data)
      const total = response.data.reduce((sum, log) => sum + (log.amount_ml || 0), 0)
      setTotalIntake(total)
    } catch (error) {
      console.error('Failed to fetch water logs:', error)
    } finally {
      setLoading(false)
    }
  }

  const addWater = async (amount) => {
    try {
      const today = new Date().toISOString().split('T')[0]
      await waterAPI.create({ amount_ml: amount, date: today })
      fetchWaterLogs()
    } catch (error) {
      console.error('Failed to add water:', error)
    }
  }

  const quickAdds = [250, 500, 1000]

  if (loading) return <Loader />

  return (
    <div className="max-w-3xl mx-auto space-y-6">
      <div>
        <h1 className="text-2xl font-bold text-dark">Water Intake</h1>
        <p className="text-gray-500">Stay hydrated throughout your pregnancy</p>
      </div>

      {/* Main Progress */}
      <motion.div
        className="card text-center"
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
      >
        <div className="flex items-center justify-center mb-4">
          <div className="relative">
            <div className="w-40 h-40 rounded-full border-8 border-gray-100 flex items-center justify-center">
              <div className="text-center">
                <div className="text-3xl font-bold text-primary">
                  {(totalIntake / 1000).toFixed(1)}L
                </div>
                <div className="text-sm text-gray-500">
                  / {dailyGoal / 1000}L
                </div>
              </div>
            </div>
            <svg className="absolute top-0 left-0 w-40 h-40 -rotate-90">
              <circle
                cx="80"
                cy="80"
                r="72"
                fill="none"
                stroke="#f3f4f6"
                strokeWidth="8"
              />
              <circle
                cx="80"
                cy="80"
                r="72"
                fill="none"
                stroke="#64B5F6"
                strokeWidth="8"
                strokeDasharray={`${2 * Math.PI * 72 * (totalIntake / dailyGoal)} ${2 * Math.PI * 72}`}
                strokeLinecap="round"
                className="transition-all duration-500"
              />
            </svg>
          </div>
        </div>

        <div className="flex justify-center gap-3 flex-wrap">
          {quickAdds.map(amount => (
            <motion.button
              key={amount}
              onClick={() => addWater(amount)}
              className="px-6 py-3 rounded-xl bg-blue/10 text-blue font-medium hover:bg-blue/20 transition-colors"
              whileHover={{ scale: 1.05 }}
              whileTap={{ scale: 0.95 }}
            >
              +{amount}ml
            </motion.button>
          ))}
        </div>

        <div className="mt-6">
          <ProgressBar 
            value={totalIntake} 
            max={dailyGoal} 
            color="blue" 
            label={`${Math.round((totalIntake / dailyGoal) * 100)}% of daily goal`}
            size="lg"
          />
        </div>
      </motion.div>

      {/* History */}
      <div>
        <h3 className="font-semibold text-dark mb-4">Today's History</h3>
        {logs.length === 0 ? (
          <EmptyState
            icon="💧"
            title="No water logged yet"
            description="Start tracking your water intake to stay healthy."
          />
        ) : (
          <div className="space-y-2">
            {logs.slice(0, 10).map((log, index) => (
              <motion.div
                key={log.id}
                className="bg-white rounded-xl p-4 shadow-sm flex justify-between items-center"
                initial={{ opacity: 0, x: -20 }}
                animate={{ opacity: 1, x: 0 }}
                transition={{ delay: index * 0.05 }}
              >
                <div className="flex items-center gap-3">
                  <div className="w-10 h-10 rounded-xl bg-blue/10 flex items-center justify-center text-blue">
                    <FiDroplet />
                  </div>
                  <div>
                    <p className="font-medium text-dark">{log.amount_ml}ml</p>
                    <p className="text-xs text-gray-500 flex items-center gap-1">
                      <FiClock className="text-xs" />
                      {new Date(log.created_at).toLocaleTimeString()}
                    </p>
                  </div>
                </div>
              </motion.div>
            ))}
          </div>
        )}
      </div>
    </div>
  )
}

export default Water