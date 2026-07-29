// src/components/layout/Sidebar.jsx
import React from 'react'
import { NavLink } from 'react-router-dom'
import { motion, AnimatePresence } from 'framer-motion'
import {
  FiHome,
  FiCalendar,
  FiHeart,
  FiCoffee,
  FiDroplet,
  FiUser,
  FiBell,
} from 'react-icons/fi'

const menuItems = [
  { path: '/dashboard', icon: FiHome, label: 'Dashboard' },
  { path: '/schedule', icon: FiCalendar, label: 'Schedule' },
  { path: '/health', icon: FiHeart, label: 'Health' },
  { path: '/meals', icon: FiCoffee, label: 'Meals' },
  { path: '/water', icon: FiDroplet, label: 'Water' },
  { path: '/profile', icon: FiUser, label: 'Profile' },
  { path: '/notifications', icon: FiBell, label: 'Notifications' },
]

const Sidebar = ({ isOpen, setIsOpen }) => {
  return (
    <>
      {/* Mobile overlay */}
      <AnimatePresence>
        {isOpen && (
          <motion.div
            className="fixed inset-0 bg-black/20 backdrop-blur-sm z-40 lg:hidden"
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            onClick={() => setIsOpen(false)}
          />
        )}
      </AnimatePresence>

      <motion.aside
        className={`
          fixed lg:sticky top-0 left-0 h-screen bg-white border-r border-gray-100 z-50
          w-64 flex flex-col transition-transform duration-300
          ${isOpen ? 'translate-x-0' : '-translate-x-full lg:translate-x-0'}
        `}
        initial={false}
      >
        <div className="p-6 border-b border-gray-100">
          <div className="flex items-center gap-2">
            <span className="text-3xl">🤰</span>
            <div>
              <h1 className="text-xl font-bold text-primary">Care Planner</h1>
              <p className="text-xs text-gray-500">Pregnancy Companion</p>
            </div>
          </div>
        </div>

        <nav className="flex-1 p-4 space-y-1 overflow-y-auto">
          {menuItems.map((item) => (
            <NavLink
              key={item.path}
              to={item.path}
              className={({ isActive }) => `
                flex items-center gap-3 px-4 py-3 rounded-xl transition-all duration-200
                ${isActive
                  ? 'bg-gradient-to-r from-primary/10 to-secondary/10 text-primary font-medium shadow-sm'
                  : 'text-gray-600 hover:bg-primary/5 hover:text-primary'
                }
              `}
              onClick={() => setIsOpen(false)}
            >
              <item.icon className="text-xl" />
              <span>{item.label}</span>
            </NavLink>
          ))}
        </nav>

        <div className="p-4 border-t border-gray-100">
          <div className="bg-gradient-to-br from-primary/10 to-secondary/10 rounded-xl p-4">
            <p className="text-xs text-gray-500 mb-1">Pregnancy Week</p>
            <p className="text-lg font-bold text-primary">Week 24</p>
            <div className="mt-2 h-1 bg-gray-200 rounded-full overflow-hidden">
              <div className="h-full bg-gradient-to-r from-primary to-secondary rounded-full w-3/5" />
            </div>
          </div>
        </div>
      </motion.aside>
    </>
  )
}

export default Sidebar