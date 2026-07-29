// src/components/layout/Navbar.jsx
import React from 'react'
import { motion } from 'framer-motion'
import { useAuth } from '../../context/AuthContext'
import NotificationBell from '../common/NotificationBell'
import { useNavigate } from 'react-router-dom'
import { FiLogOut, FiUser } from 'react-icons/fi'

const Navbar = ({ toggleSidebar }) => {
  const { user, logout } = useAuth()
  const navigate = useNavigate()

  const handleLogout = () => {
    logout()
    navigate('/login')
  }

  return (
    <motion.nav
      className="bg-white/80 backdrop-blur-lg border-b border-gray-100 px-4 py-3 sticky top-0 z-40"
      initial={{ y: -20, opacity: 0 }}
      animate={{ y: 0, opacity: 1 }}
      transition={{ duration: 0.3 }}
    >
      <div className="flex items-center justify-between">
        <div className="flex items-center gap-4">
          <button
            onClick={toggleSidebar}
            className="lg:hidden p-2 rounded-lg hover:bg-primary/10 transition-colors"
            aria-label="Toggle sidebar"
          >
            <svg className="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M4 6h16M4 12h16M4 18h16" />
            </svg>
          </button>
          <div className="flex items-center gap-2">
            <span className="text-2xl">🤰</span>
            <span className="text-lg font-bold text-primary hidden sm:block">
              Pregnancy Care
            </span>
          </div>
        </div>

        <div className="flex items-center gap-3">
          <NotificationBell count={0} />

          <div className="flex items-center gap-3">
            <div className="hidden md:flex flex-col items-end">
              <span className="text-sm font-medium text-dark">{user?.username || 'User'}</span>
              <span className="text-xs text-gray-500">Week {user?.pregnancy_week || 'N/A'}</span>
            </div>
            <button
              onClick={() => navigate('/profile')}
              className="w-10 h-10 rounded-full bg-gradient-to-br from-primary to-secondary flex items-center justify-center text-white font-bold hover:shadow-lg transition-shadow"
            >
              {user?.username?.charAt(0)?.toUpperCase() || 'U'}
            </button>
          </div>

          <button
            onClick={handleLogout}
            className="p-2 rounded-lg hover:bg-red-50 text-gray-500 hover:text-red-500 transition-colors"
            aria-label="Logout"
          >
            <FiLogOut className="text-xl" />
          </button>
        </div>
      </div>
    </motion.nav>
  )
}

export default Navbar