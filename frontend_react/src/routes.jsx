// src/routes.jsx
import React from 'react'
import { Route, Navigate } from 'react-router-dom'

export const routes = [
  {
    path: '/',
    element: <Navigate to="/dashboard" replace />,
  },
  {
    path: '/dashboard',
    component: 'Dashboard',
    name: 'Dashboard',
    icon: 'FiHome',
  },
  {
    path: '/schedule',
    component: 'Schedule',
    name: 'Schedule',
    icon: 'FiCalendar',
  },
  {
    path: '/schedule/add',
    component: 'AddSchedule',
    name: 'Add Schedule',
    icon: 'FiPlus',
  },
  {
    path: '/schedule/edit/:id',
    component: 'AddSchedule',
    name: 'Edit Schedule',
    icon: 'FiEdit2',
  },
  {
    path: '/profile',
    component: 'Profile',
    name: 'Profile',
    icon: 'FiUser',
  },
  {
    path: '/health',
    component: 'Health',
    name: 'Health',
    icon: 'FiHeart',
  },
  {
    path: '/meals',
    component: 'Meals',
    name: 'Meals',
    icon: 'FiCoffee',
  },
  {
    path: '/water',
    component: 'Water',
    name: 'Water',
    icon: 'FiDroplet',
  },
  {
    path: '/notifications',
    component: 'Notifications',
    name: 'Notifications',
    icon: 'FiBell',
  },
]

export default routes