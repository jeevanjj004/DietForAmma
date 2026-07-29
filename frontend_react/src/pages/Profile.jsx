// src/pages/Profile.jsx
import React, { useState } from 'react'
import { motion } from 'framer-motion'
import { useAuth } from '../context/AuthContext'
import { FiEdit2, FiPhone, FiMail, FiCalendar, FiUser, FiHeart, FiClipboard } from 'react-icons/fi'

const Profile = () => {
  const { user } = useAuth()
  const [isEditing, setIsEditing] = useState(false)

  const profileData = {
    name: user?.username || 'Sarah Johnson',
    email: user?.email || 'sarah@example.com',
    phone: user?.phone || '+1 234 567 8900',
    pregnancyWeek: user?.pregnancy_week || 24,
    dueDate: user?.due_date || '2024-08-15',
    bloodGroup: user?.blood_group || 'O+',
    doctorName: user?.doctor_name || 'Dr. Emily Chen',
    emergencyContact: user?.emergency_contact || '+1 234 567 8901',
  }

  const infoCards = [
    { icon: FiCalendar, label: 'Pregnancy Week', value: `Week ${profileData.pregnancyWeek}` },
    { icon: FiHeart, label: 'Due Date', value: new Date(profileData.dueDate).toLocaleDateString() },
    { icon: FiClipboard, label: 'Blood Group', value: profileData.bloodGroup },
    { icon: FiUser, label: 'Doctor', value: profileData.doctorName },
  ]

  return (
    <div className="max-w-4xl mx-auto space-y-6">
      {/* Header */}
      <div className="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4">
        <h1 className="text-2xl font-bold text-dark">Profile</h1>
        <button
          onClick={() => setIsEditing(!isEditing)}
          className="btn-primary inline-flex items-center gap-2"
        >
          <FiEdit2 />
          {isEditing ? 'Cancel' : 'Edit Profile'}
        </button>
      </div>

      {/* Profile Card */}
      <motion.div
        className="card relative overflow-hidden"
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.5 }}
      >
        <div className="absolute top-0 right-0 w-64 h-64 bg-gradient-to-br from-primary/10 to-secondary/10 rounded-full -translate-y-1/2 translate-x-1/2" />
        
        <div className="relative flex flex-col md:flex-row items-center gap-6">
          <div className="w-24 h-24 rounded-full bg-gradient-to-br from-primary to-secondary flex items-center justify-center text-white text-3xl font-bold shadow-lg flex-shrink-0">
            {profileData.name.charAt(0).toUpperCase()}
          </div>
          
          <div className="flex-1 text-center md:text-left">
            <h2 className="text-2xl font-bold text-dark">{profileData.name}</h2>
            <p className="text-gray-500">{profileData.email}</p>
            <div className="flex flex-wrap justify-center md:justify-start gap-4 mt-2">
              <span className="flex items-center gap-1 text-sm text-gray-500">
                <FiPhone /> {profileData.phone}
              </span>
              <span className="flex items-center gap-1 text-sm text-gray-500">
                <FiMail /> {profileData.email}
              </span>
            </div>
          </div>
          
          <div className="bg-primary/10 rounded-2xl px-6 py-3 text-center">
            <p className="text-xs text-gray-500">Days Left</p>
            <p className="text-2xl font-bold text-primary">
              {Math.ceil((new Date(profileData.dueDate) - new Date()) / (1000 * 60 * 60 * 24))}
            </p>
          </div>
        </div>
      </motion.div>

      {/* Info Grid */}
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
        {infoCards.map((card, index) => (
          <motion.div
            key={index}
            className="bg-white rounded-2xl p-4 shadow-md hover:shadow-lg transition-shadow"
            initial={{ opacity: 0, y: 20 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ delay: index * 0.1 }}
          >
            <div className="w-10 h-10 rounded-xl bg-primary/10 flex items-center justify-center mb-2">
              <card.icon className="text-primary text-xl" />
            </div>
            <p className="text-xs text-gray-500">{card.label}</p>
            <p className="font-semibold text-dark">{card.value}</p>
          </motion.div>
        ))}
      </div>

      {/* Emergency Contact */}
      <motion.div
        className="card border-2 border-red-100 bg-red-50/30"
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ delay: 0.4 }}
      >
        <div className="flex items-center gap-3">
          <div className="w-10 h-10 rounded-xl bg-red-100 flex items-center justify-center">
            <FiHeart className="text-red-500" />
          </div>
          <div>
            <h4 className="font-semibold text-dark">Emergency Contact</h4>
            <p className="text-sm text-gray-600">{profileData.emergencyContact}</p>
          </div>
        </div>
      </motion.div>
    </div>
  )
}

export default Profile