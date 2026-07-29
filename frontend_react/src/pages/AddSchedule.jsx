// src/pages/AddSchedule.jsx
import React, { useState, useEffect } from 'react'
import { useNavigate, useParams } from 'react-router-dom'
import { motion } from 'framer-motion'
import { scheduleAPI } from '../api/api'
import { FiArrowLeft, FiCalendar, FiClock, FiRepeat } from 'react-icons/fi'

const categories = [
  { value: 'MEDICINE', label: '💊 Medicine' },
  { value: 'FOOD', label: '🍽️ Food' },
  { value: 'WATER', label: '💧 Water' },
  { value: 'EXERCISE', label: '🏃 Exercise' },
  { value: 'CHECKUP', label: '🏥 Checkup' },
]


const repeatOptions = [
  { value: 'ONCE', label: 'One Time' },
  { value: 'DAILY', label: 'Daily' },
  { value: 'WEEKLY', label: 'Weekly' },
  { value: 'MONTHLY', label: 'Monthly' },
]

const AddSchedule = () => {
  const { id } = useParams()
  const navigate = useNavigate()
  const [loading, setLoading] = useState(false)
  const [formData, setFormData] = useState({
    title: '',
    category: 'medicine',
    description: '',
    schedule_date: '',
    schedule_time: '',
    repeat: 'once',
  })

  useEffect(() => {
    if (id) {
      fetchSchedule()
    }
  }, [id])

  const fetchSchedule = async () => {
    try {
      const response = await scheduleAPI.getById(id)
      const data = response.data
      setFormData({
        title: data.title || '',
        category: data.category || 'medicine',
        description: data.description || '',
        schedule_date: data.schedule_date || '',
        schedule_time: data.schedule_time || '',
        repeat: data.repeat || 'once',
      })
    } catch (error) {
      console.error('Failed to fetch schedule:', error)
    }
  }

  const handleChange = (e) => {
    const { name, value } = e.target
    setFormData(prev => ({ ...prev, [name]: value }))
  }

  const handleSubmit = async (e) => {
    e.preventDefault()
    setLoading(true)
    
    try {
      if (id) {
        await scheduleAPI.update(id, formData)
      } else {
        await scheduleAPI.create(formData)
      }
      navigate('/schedule')
    } catch (error) {
      console.error('Failed to save schedule:', error)
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className="max-w-2xl mx-auto">
      <div className="flex items-center gap-4 mb-6">
        <button
          onClick={() => navigate('/schedule')}
          className="p-2 rounded-lg hover:bg-primary/10 transition-colors"
        >
          <FiArrowLeft className="text-xl" />
        </button>
        <h1 className="text-2xl font-bold text-dark">
          {id ? 'Edit Schedule' : 'Add New Schedule'}
        </h1>
      </div>

      <motion.form
        onSubmit={handleSubmit}
        className="card space-y-6"
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.5 }}
      >
        <div>
          <label className="label">Title</label>
          <input
            type="text"
            name="title"
            value={formData.title}
            onChange={handleChange}
            className="input-field"
            placeholder="Enter schedule title"
            required
          />
        </div>

        <div>
          <label className="label">Category</label>
          <div className="grid grid-cols-2 sm:grid-cols-3 gap-3">
            {categories.map(cat => (
              <button
                key={cat.value}
                type="button"
                onClick={() => setFormData(prev => ({ ...prev, category: cat.value }))}
                className={`p-3 rounded-xl border-2 transition-all ${
                  formData.category === cat.value
                    ? 'border-primary bg-primary/5 text-primary'
                    : 'border-gray-200 hover:border-primary/30 text-gray-600'
                }`}
              >
                {cat.label}
              </button>
            ))}
          </div>
        </div>

        <div>
          <label className="label">Description</label>
          <textarea
            name="description"
            value={formData.description}
            onChange={handleChange}
            className="input-field resize-none"
            rows="3"
            placeholder="Add any additional details..."
          />
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
          <div>
            <label className="label">Date</label>
            <div className="relative">
              <FiCalendar className="absolute left-4 top-1/2 -translate-y-1/2 text-gray-400" />
              <input
                type="date"
                name="schedule_date"
                value={formData.schedule_date}
                onChange={handleChange}
                className="input-field pl-11"
                required
              />
            </div>
          </div>
          <div>
            <label className="label">Time</label>
            <div className="relative">
              <FiClock className="absolute left-4 top-1/2 -translate-y-1/2 text-gray-400" />
              <input
                type="time"
                name="schedule_time"
                value={formData.schedule_time}
                onChange={handleChange}
                className="input-field pl-11"
                required
              />
            </div>
          </div>
        </div>

        <div>
          <label className="label">Repeat</label>
          <div className="relative">
            <FiRepeat className="absolute left-4 top-1/2 -translate-y-1/2 text-gray-400" />
            <select
              name="repeat"
              value={formData.repeat}
              onChange={handleChange}
              className="input-field pl-11 appearance-none"
            >
              {repeatOptions.map(opt => (
                <option key={opt.value} value={opt.value}>
                  {opt.label}
                </option>
              ))}
            </select>
          </div>
        </div>

        <button
          type="submit"
          disabled={loading}
          className="w-full btn-primary relative"
        >
          {loading ? (
            <div className="flex items-center justify-center gap-2">
              <div className="w-5 h-5 border-2 border-white/30 border-t-white rounded-full animate-spin" />
              Saving...
            </div>
          ) : (
            id ? 'Update Schedule' : 'Create Schedule'
          )}
        </button>
      </motion.form>
    </div>
  )
}

export default AddSchedule