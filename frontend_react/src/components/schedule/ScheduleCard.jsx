// src/components/schedule/ScheduleCard.jsx
import React from 'react'
import { motion } from 'framer-motion'
import { Link } from 'react-router-dom'
import { FiEdit2, FiTrash2, FiCheck, FiClock } from 'react-icons/fi'

const categoryColors = {
  medicine: 'primary',
  food: 'orange',
  water: 'blue',
  exercise: 'green',
  checkup: 'secondary',
}

const categoryIcons = {
  medicine: '💊',
  food: '🍽️',
  water: '💧',
  exercise: '🏃',
  checkup: '🏥',
}

const ScheduleCard = ({ schedule, onComplete, onDelete, index }) => {
  const { id, title, category, schedule_time, repeat, completed } = schedule

  return (
    <motion.div
      className={`card card-hover ${completed ? 'opacity-75' : ''}`}
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ delay: index * 0.05 }}
      whileHover={{ scale: 1.02 }}
    >
      <div className="flex items-start gap-4">
        <div className={`w-12 h-12 rounded-xl bg-${categoryColors[category] || 'primary'}/10 flex items-center justify-center text-2xl flex-shrink-0`}>
          {categoryIcons[category] || '📋'}
        </div>
        
        <div className="flex-1 min-w-0">
          <div className="flex items-start justify-between gap-2">
            <div>
              <h4 className={`font-semibold text-dark truncate ${completed ? 'line-through' : ''}`}>
                {title}
              </h4>
              <div className="flex items-center gap-2 mt-1 flex-wrap">
                <span className="text-xs px-2 py-1 rounded-full bg-gray-100 text-gray-600 capitalize">
                  {category}
                </span>
                {repeat && (
                  <span className="text-xs px-2 py-1 rounded-full bg-primary/10 text-primary capitalize">
                    {repeat}
                  </span>
                )}
              </div>
            </div>
            <div className="flex items-center gap-1 flex-shrink-0">
              <button
                onClick={() => onComplete(id)}
                className={`p-1.5 rounded-lg transition-colors ${
                  completed 
                    ? 'bg-green/10 text-green hover:bg-green/20'
                    : 'bg-gray-100 text-gray-400 hover:bg-primary/10 hover:text-primary'
                }`}
                aria-label="Toggle completion"
              >
                <FiCheck className="text-sm" />
              </button>
              <Link
                to={`/schedule/edit/${id}`}
                className="p-1.5 rounded-lg bg-gray-100 text-gray-400 hover:bg-blue/10 hover:text-blue transition-colors"
                aria-label="Edit schedule"
              >
                <FiEdit2 className="text-sm" />
              </Link>
              <button
                onClick={() => onDelete(id)}
                className="p-1.5 rounded-lg bg-gray-100 text-gray-400 hover:bg-red/10 hover:text-red transition-colors"
                aria-label="Delete schedule"
              >
                <FiTrash2 className="text-sm" />
              </button>
            </div>
          </div>
          
          <div className="flex items-center gap-4 mt-2 text-sm text-gray-500">
            <span className="flex items-center gap-1">
              <FiClock className="text-xs" />
              {schedule_time || 'All day'}
            </span>
            {schedule.schedule_date && (
              <span>
                {new Date(schedule.schedule_date).toLocaleDateString()}
              </span>
            )}
          </div>
        </div>
      </div>
    </motion.div>
  )
}

export default ScheduleCard