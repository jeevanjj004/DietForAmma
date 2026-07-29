// src/pages/Meals.jsx
import React, { useState, useEffect } from 'react'
import { motion, AnimatePresence } from 'framer-motion'
import { mealsAPI } from '../api/api'
import Loader from '../components/common/Loader'
import EmptyState from '../components/common/EmptyState'
import MealCard from '../components/nutrition/MealCard'
import { FiPlus, FiSearch } from 'react-icons/fi'

const mealTypes = ['breakfast', 'lunch', 'dinner', 'snacks']

const Meals = () => {
  const [meals, setMeals] = useState([])
  const [loading, setLoading] = useState(true)
  const [searchTerm, setSearchTerm] = useState('')
  const [filter, setFilter] = useState('all')
  const [showForm, setShowForm] = useState(false)
  const [formData, setFormData] = useState({
    meal_type: 'breakfast',
    meal_name: '',
    calories: '',
    protein: '',
    carbohydrates: '',
    fat: '',
    meal_date: '',
  })

  useEffect(() => {
    fetchMeals()
  }, [])

  const fetchMeals = async () => {
    try {
      const response = await mealsAPI.getAll()
      setMeals(response.data)
    } catch (error) {
      console.error('Failed to fetch meals:', error)
    } finally {
      setLoading(false)
    }
  }

  const handleSubmit = async (e) => {
    e.preventDefault()
    try {
      await mealsAPI.create(formData)
      setFormData({
        meal_type: 'breakfast',
        meal_name: '',
        calories: '',
        protein: '',
        carbohydrates: '',
        fat: '',
        meal_date: '',
      })
      setShowForm(false)
      fetchMeals()
    } catch (error) {
      console.error('Failed to create meal:', error)
    }
  }

  const handleDelete = async (id) => {
    if (!window.confirm('Are you sure you want to delete this meal?')) return
    try {
      await mealsAPI.delete(id)
      setMeals(prev => prev.filter(meal => meal.id !== id))
    } catch (error) {
      console.error('Failed to delete meal:', error)
    }
  }

  const filteredMeals = meals.filter(meal => {
    const matchesSearch = meal.meal_name.toLowerCase().includes(searchTerm.toLowerCase())
    const matchesFilter = filter === 'all' || meal.meal_type === filter
    return matchesSearch && matchesFilter
  })

  const totalCalories = meals.reduce((sum, meal) => sum + (meal.calories || 0), 0)
  const totalProtein = meals.reduce((sum, meal) => sum + (meal.protein || 0), 0)
  const totalCarbs = meals.reduce((sum, meal) => sum + (meal.carbohydrates || 0), 0)
  const totalFat = meals.reduce((sum, meal) => sum + (meal.fat || 0), 0)

  if (loading) return <Loader />

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4">
        <div>
          <h1 className="text-2xl font-bold text-dark">Meal Tracker</h1>
          <p className="text-gray-500">Track your daily nutrition</p>
        </div>
        <button
          onClick={() => setShowForm(!showForm)}
          className="btn-primary inline-flex items-center gap-2"
        >
          <FiPlus />
          Log Meal
        </button>
      </div>

      {/* Stats */}
      <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
        {[
          { label: 'Total Calories', value: `${totalCalories} kcal`, color: 'primary' },
          { label: 'Protein', value: `${totalProtein}g`, color: 'green' },
          { label: 'Carbs', value: `${totalCarbs}g`, color: 'blue' },
          { label: 'Fat', value: `${totalFat}g`, color: 'orange' },
        ].map((stat, index) => (
          <motion.div
            key={index}
            className="bg-white rounded-2xl p-4 shadow-md"
            initial={{ opacity: 0, y: 20 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ delay: index * 0.1 }}
          >
            <p className="text-xs text-gray-500">{stat.label}</p>
            <p className={`text-lg font-bold text-${stat.color}`}>{stat.value}</p>
          </motion.div>
        ))}
      </div>

      {/* Form */}
      {showForm && (
        <motion.div
          className="card"
          initial={{ opacity: 0, y: -20 }}
          animate={{ opacity: 1, y: 0 }}
          exit={{ opacity: 0, y: -20 }}
        >
          <h3 className="font-semibold text-dark mb-4">Log Meal</h3>
          <form onSubmit={handleSubmit} className="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
              <label className="label">Meal Type</label>
              <select
                name="meal_type"
                value={formData.meal_type}
                onChange={(e) => setFormData(prev => ({ ...prev, meal_type: e.target.value }))}
                className="input-field"
              >
                {mealTypes.map(type => (
                  <option key={type} value={type}>
                    {type.charAt(0).toUpperCase() + type.slice(1)}
                  </option>
                ))}
              </select>
            </div>
            <div>
              <label className="label">Meal Name</label>
              <input
                type="text"
                name="meal_name"
                value={formData.meal_name}
                onChange={(e) => setFormData(prev => ({ ...prev, meal_name: e.target.value }))}
                className="input-field"
                placeholder="What did you eat?"
                required
              />
            </div>
            <div>
              <label className="label">Calories (kcal)</label>
              <input
                type="number"
                name="calories"
                value={formData.calories}
                onChange={(e) => setFormData(prev => ({ ...prev, calories: e.target.value }))}
                className="input-field"
                placeholder="0"
              />
            </div>
            <div>
              <label className="label">Date</label>
              <input
                type="date"
                name="meal_date"
                value={formData.meal_date}
                onChange={(e) => setFormData(prev => ({ ...prev, meal_date: e.target.value }))}
                className="input-field"
                required
              />
            </div>
            <div>
              <label className="label">Protein (g)</label>
              <input
                type="number"
                name="protein"
                value={formData.protein}
                onChange={(e) => setFormData(prev => ({ ...prev, protein: e.target.value }))}
                className="input-field"
                placeholder="0"
              />
            </div>
            <div>
              <label className="label">Carbohydrates (g)</label>
              <input
                type="number"
                name="carbohydrates"
                value={formData.carbohydrates}
                onChange={(e) => setFormData(prev => ({ ...prev, carbohydrates: e.target.value }))}
                className="input-field"
                placeholder="0"
              />
            </div>
            <div>
              <label className="label">Fat (g)</label>
              <input
                type="number"
                name="fat"
                value={formData.fat}
                onChange={(e) => setFormData(prev => ({ ...prev, fat: e.target.value }))}
                className="input-field"
                placeholder="0"
              />
            </div>
            <div className="flex items-end gap-3">
              <button type="submit" className="btn-primary flex-1">
                Save Meal
              </button>
              <button
                type="button"
                onClick={() => setShowForm(false)}
                className="btn-outline flex-1"
              >
                Cancel
              </button>
            </div>
          </form>
        </motion.div>
      )}

      {/* Search & Filter */}
      <div className="flex flex-col sm:flex-row gap-3">
        <div className="flex-1 relative">
          <FiSearch className="absolute left-4 top-1/2 -translate-y-1/2 text-gray-400" />
          <input
            type="text"
            placeholder="Search meals..."
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
            className="input-field pl-11"
          />
        </div>
        <div className="flex gap-2 overflow-x-auto pb-2">
          <button
            onClick={() => setFilter('all')}
            className={`px-4 py-2 rounded-xl text-sm font-medium whitespace-nowrap transition-colors ${
              filter === 'all' ? 'bg-primary text-white' : 'bg-gray-100 text-gray-600 hover:bg-gray-200'
            }`}
          >
            All
          </button>
          {mealTypes.map(type => (
            <button
              key={type}
              onClick={() => setFilter(type)}
              className={`px-4 py-2 rounded-xl text-sm font-medium capitalize whitespace-nowrap transition-colors ${
                filter === type ? 'bg-primary text-white' : 'bg-gray-100 text-gray-600 hover:bg-gray-200'
              }`}
            >
              {type}
            </button>
          ))}
        </div>
      </div>

      {/* Meals List */}
      <AnimatePresence mode="wait">
        {filteredMeals.length === 0 ? (
          <EmptyState
            icon="🍽️"
            title="No meals logged"
            description="Start tracking your meals to maintain a healthy diet."
            actionText="Log Meal"
          />
        ) : (
          <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
            {filteredMeals.map((meal, index) => (
              <MealCard
                key={meal.id}
                meal={meal}
                onDelete={handleDelete}
                index={index}
              />
            ))}
          </div>
        )}
      </AnimatePresence>
    </div>
  )
}

export default Meals