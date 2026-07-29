// src/pages/Notifications.jsx
import React, { useState } from 'react'
import { motion, AnimatePresence } from 'framer-motion'
import { FiBell, FiCheck, FiClock, FiTrash2 } from 'react-icons/fi'
import EmptyState from '../components/common/EmptyState'

const Notifications = () => {
  const [notifications, setNotifications] = useState([
    {
      id: 1,
      title: 'Medication Reminder',
      message: 'Time to take your prenatal vitamins',
      time: '2 hours ago',
      read: false,
      type: 'reminder',
    },
    {
      id: 2,
      title: 'Water Intake',
      message: 'You\'ve reached 70% of your daily water goal',
      time: '4 hours ago',
      read: false,
      type: 'achievement',
    },
    {
      id: 3,
      title: 'Upcoming Checkup',
      message: 'Your next appointment is in 3 days',
      time: '1 day ago',
      read: true,
      type: 'appointment',
    },
  ])

  const unreadCount = notifications.filter(n => !n.read).length

  const markAsRead = (id) => {
    setNotifications(prev =>
      prev.map(n => n.id === id ? { ...n, read: true } : n)
    )
  }

  const markAllAsRead = () => {
    setNotifications(prev =>
      prev.map(n => ({ ...n, read: true }))
    )
  }

  const deleteNotification = (id) => {
    setNotifications(prev => prev.filter(n => n.id !== id))
  }

  return (
    <div className="max-w-3xl mx-auto space-y-6">
      {/* Header */}
      <div className="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4">
        <div>
          <h1 className="text-2xl font-bold text-dark">Notifications</h1>
          <p className="text-gray-500">
            {unreadCount} unread {unreadCount === 1 ? 'notification' : 'notifications'}
          </p>
        </div>
        {unreadCount > 0 && (
          <button
            onClick={markAllAsRead}
            className="text-primary font-medium hover:underline"
          >
            Mark all as read
          </button>
        )}
      </div>

      {/* Notifications List */}
      <AnimatePresence mode="wait">
        {notifications.length === 0 ? (
          <EmptyState
            icon="🔔"
            title="All caught up!"
            description="You have no notifications right now."
          />
        ) : (
          <div className="space-y-3">
            {notifications.map((notification, index) => (
              <motion.div
                key={notification.id}
                className={`bg-white rounded-2xl p-4 shadow-md hover:shadow-lg transition-all ${
                  !notification.read ? 'border-l-4 border-primary' : 'opacity-75'
                }`}
                initial={{ opacity: 0, y: 20 }}
                animate={{ opacity: 1, y: 0 }}
                exit={{ opacity: 0, height: 0 }}
                transition={{ delay: index * 0.05 }}
              >
                <div className="flex items-start gap-4">
                  <div className={`w-10 h-10 rounded-xl flex items-center justify-center flex-shrink-0 ${
                    notification.type === 'reminder' ? 'bg-primary/10 text-primary' :
                    notification.type === 'achievement' ? 'bg-green/10 text-green' :
                    'bg-secondary/10 text-secondary'
                  }`}>
                    <FiBell />
                  </div>
                  
                  <div className="flex-1 min-w-0">
                    <div className="flex justify-between items-start">
                      <div>
                        <h4 className={`font-semibold text-dark ${!notification.read ? 'text-primary' : ''}`}>
                          {notification.title}
                        </h4>
                        <p className="text-sm text-gray-600 mt-1">{notification.message}</p>
                      </div>
                      <div className="flex items-center gap-1 flex-shrink-0 ml-4">
                        {!notification.read && (
                          <button
                            onClick={() => markAsRead(notification.id)}
                            className="p-1.5 rounded-lg bg-primary/10 text-primary hover:bg-primary/20 transition-colors"
                            aria-label="Mark as read"
                          >
                            <FiCheck className="text-sm" />
                          </button>
                        )}
                        <button
                          onClick={() => deleteNotification(notification.id)}
                          className="p-1.5 rounded-lg bg-gray-100 text-gray-400 hover:bg-red/10 hover:text-red transition-colors"
                          aria-label="Delete notification"
                        >
                          <FiTrash2 className="text-sm" />
                        </button>
                      </div>
                    </div>
                    <div className="flex items-center gap-2 mt-2 text-xs text-gray-500">
                      <FiClock />
                      {notification.time}
                    </div>
                  </div>
                </div>
              </motion.div>
            ))}
          </div>
        )}
      </AnimatePresence>
    </div>
  )
}

export default Notifications