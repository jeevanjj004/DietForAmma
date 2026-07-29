// src/components/common/EmptyState.jsx
import React from 'react'
import { motion } from 'framer-motion'

const EmptyState = ({ icon, title, description, action, actionText }) => {
  return (
    <motion.div
      className="text-center py-12 px-4"
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ duration: 0.5 }}
    >
      <div className="text-6xl mb-4">{icon}</div>
      <h3 className="text-xl font-semibold text-dark mb-2">{title}</h3>
      <p className="text-gray-500 mb-6 max-w-md mx-auto">{description}</p>
      {action && (
        <button
          onClick={action}
          className="btn-primary inline-flex items-center gap-2"
        >
          {actionText}
        </button>
      )}
    </motion.div>
  )
}

export default EmptyState