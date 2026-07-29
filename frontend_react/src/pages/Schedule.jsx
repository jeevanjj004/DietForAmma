// src/pages/Schedule.jsx
import React, { useState, useEffect } from 'react'
import { motion, AnimatePresence } from 'framer-motion'
import { Link } from 'react-router-dom'
import { scheduleAPI } from '../api/api'
import ScheduleCard from '../components/schedule/ScheduleCard'
import Loader from '../components/common/Loader'
import EmptyState from '../components/common/EmptyState'
import { FiPlus, FiSearch, FiFilter } from 'react-icons/fi'

const Schedule = () => {
  const [schedules, setSchedules] = useState([])
  const [loading, setLoading] = useState(true)
  const [searchTerm, setSearchTerm] = useState('')
  const [filter, setFilter] = useState('all')

  useEffect(() => {
    fetchSchedules()
  }, [])

  const fetchSchedules = async () => {
    try {
      const response = await scheduleAPI.getAll()
      setSchedules(response.data)
    } catch (error) {
      console.error('Failed to fetch schedules:', error)
    } finally {
      setLoading(false)
    }
  }

  const handleComplete = async (id) => {
    try {
      await scheduleAPI.complete(id)
      setSchedules(prev => 
        prev.map(schedule => 
          schedule.id === id ? { ...schedule, completed: !schedule.completed } : schedule
        )
      )
    } catch (error) {
      console.error('Failed to update schedule:', error)
    }
  }

  const handleDelete = async (id) => {
    if (!window.confirm('Are you sure you want to delete this schedule?')) return
    try {
      await scheduleAPI.delete(id)
      setSchedules(prev => prev.filter(schedule => schedule.id !== id))
    } catch (error) {
      console.error('Failed to delete schedule:', error)
    }
  }

  const filteredSchedules = schedules.filter(schedule => {
    const matchesSearch = schedule.title.toLowerCase().includes(searchTerm.toLowerCase())
    const matchesFilter = filter === 'all' || 
      (filter === 'completed' && schedule.completed) ||
      (filter === 'pending' && !schedule.completed)
    return matchesSearch && matchesFilter
  })

  if (loading) return <Loader />

  const categories = [
    { label: 'All', value: 'all' },
    { label: 'Completed', value: 'completed' },
    { label: 'Pending', value: 'pending' },
  ]

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4">
        <div>
          <h1 className="text-2xl font-bold text-dark">Your Schedule</h1>
          <p className="text-gray-500">Manage your daily activities and reminders</p>
        </div>
        <Link to="/schedule/add" className="btn-primary inline-flex items-center gap-2">
          <FiPlus />
          Add Schedule
        </Link>
      </div>

      {/* Search & Filter */}
      <div className="flex flex-col sm:flex-row gap-3">
        <div className="flex-1 relative">
          <FiSearch className="absolute left-4 top-1/2 -translate-y-1/2 text-gray-400" />
          <input
            type="text"
            placeholder="Search schedules..."
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
            className="input-field pl-11"
          />
        </div>
        <div className="flex gap-2">
          {categories.map(cat => (
            <button
              key={cat.value}
              onClick={() => setFilter(cat.value)}
              className={`px-4 py-2 rounded-xl text-sm font-medium transition-colors ${
                filter === cat.value
                  ? 'bg-primary text-white'
                  : 'bg-gray-100 text-gray-600 hover:bg-gray-200'
              }`}
            >
              {cat.label}
            </button>
          ))}
        </div>
      </div>

      {/* Schedule List */}
      <AnimatePresence mode="wait">
        {filteredSchedules.length === 0 ? (
          <EmptyState
            icon="📋"
            title="No schedules found"
            description="Start adding your daily activities and reminders to stay organized."
            actionText="Add Schedule"
          />
        ) : (
          <motion.div
            className="grid grid-cols-1 md:grid-cols-2 gap-4"
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
          >
            {filteredSchedules.map((schedule, index) => (
              <ScheduleCard
                key={schedule.id}
                schedule={schedule}
                onComplete={handleComplete}
                onDelete={handleDelete}
                index={index}
              />
            ))}
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  )
}

export default Schedule