// src/components/layout/Footer.jsx
import React from 'react'
import { motion } from 'framer-motion'

const Footer = () => {
  return (
    <motion.footer
      className="bg-white/80 backdrop-blur-lg border-t border-gray-100 px-6 py-4 mt-auto"
      initial={{ opacity: 0 }}
      animate={{ opacity: 1 }}
      transition={{ delay: 0.3 }}
    >
      <div className="max-w-7xl mx-auto flex flex-col sm:flex-row justify-between items-center gap-2 text-sm text-gray-500">
        <p>
          © {new Date().getFullYear()} Pregnancy Care Planner. Made with ❤️
        </p>
        <div className="flex items-center gap-4">
          <span className="flex items-center gap-1">
            <span className="w-2 h-2 bg-green rounded-full animate-pulse" />
            Safe & Secure
          </span>
          <span>v1.0.0</span>
        </div>
      </div>
    </motion.footer>
  )
}

export default Footer