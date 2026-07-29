// src/components/common/ProgressBar.jsx
import React from 'react'
import { motion } from 'framer-motion'

const ProgressBar = ({ value, max = 100, color = 'primary', label, showPercentage = true, size = 'md' }) => {
  const percentage = Math.min((value / max) * 100, 100)
  const isComplete = percentage >= 100

  const sizeClasses = {
    sm: 'h-2',
    md: 'h-3',
    lg: 'h-4',
  }

  const colorClasses = {
    primary: 'bg-primary',
    secondary: 'bg-secondary',
    blue: 'bg-blue',
    green: 'bg-green',
    orange: 'bg-orange',
  }

  return (
    <div className="w-full">
      {label && (
        <div className="flex justify-between items-center mb-2">
          <span className="text-sm font-medium text-gray-700">{label}</span>
          {showPercentage && (
            <span className="text-sm font-semibold text-primary">
              {Math.round(percentage)}%
            </span>
          )}
        </div>
      )}
      <div className={`w-full bg-gray-200 rounded-full overflow-hidden ${sizeClasses[size]}`}>
        <motion.div
          className={`${colorClasses[color]} rounded-full h-full transition-all duration-500`}
          initial={{ width: 0 }}
          animate={{ width: `${percentage}%` }}
          transition={{ duration: 0.8, ease: 'easeOut' }}
        />
      </div>
      {isComplete && (
        <motion.p
          className="text-sm text-green font-medium mt-1"
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
        >
          ✓ Complete!
        </motion.p>
      )}
    </div>
  )
}

export default ProgressBar