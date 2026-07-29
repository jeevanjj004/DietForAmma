// src/components/common/NotificationBell.jsx
import React, { useState, useEffect } from 'react'
import { motion, AnimatePresence } from 'framer-motion'
import { IoNotificationsOutline, IoNotifications } from 'react-icons/io5'
import { useNavigate } from 'react-router-dom'

const NotificationBell = ({ count = 0, onClick }) => {
  const [isOpen, setIsOpen] = useState(false)

  const handleClick = () => {
    setIsOpen(!isOpen)
    if (onClick) onClick()
  }

  return (
    <div className="relative">
      <button
        onClick={handleClick}
        className="relative p-2 rounded-full hover:bg-primary/10 transition-colors duration-200"
        aria-label="Notifications"
      >
        <IoNotificationsOutline className="text-2xl text-gray-600 hover:text-primary transition-colors" />
        {count > 0 && (
          <motion.span
            className="absolute -top-1 -right-1 bg-red-500 text-white text-xs rounded-full w-5 h-5 flex items-center justify-center font-bold"
            initial={{ scale: 0 }}
            animate={{ scale: 1 }}
            transition={{ type: 'spring', stiffness: 500, damping: 15 }}
          >
            {count > 99 ? '99+' : count}
          </motion.span>
        )}
      </button>

      <AnimatePresence>
        {isOpen && (
          <motion.div
            className="absolute right-0 mt-2 w-80 bg-white rounded-2xl shadow-xl border border-gray-100 overflow-hidden z-50"
            initial={{ opacity: 0, y: -10, scale: 0.95 }}
            animate={{ opacity: 1, y: 0, scale: 1 }}
            exit={{ opacity: 0, y: -10, scale: 0.95 }}
            transition={{ duration: 0.2 }}
          >
            <div className="p-4 border-b border-gray-100">
              <h3 className="font-semibold text-dark">Notifications</h3>
            </div>
            <div className="max-h-80 overflow-y-auto">
              <div className="p-4 text-center text-gray-500 text-sm">
                No notifications yet
              </div>
            </div>
            <div className="p-3 border-t border-gray-100">
              <button
                onClick={() => navigate('/notifications')}
                className="w-full text-primary text-sm font-medium hover:underline"
              >
                View all notifications
              </button>
            </div>
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  )
}

export default NotificationBell