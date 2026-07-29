// src/components/nutrition/MealCard.jsx
import React from 'react'
import { motion } from 'framer-motion'
import { FiTrash2 } from 'react-icons/fi'

const mealTypeEmojis = {
  breakfast: '🌅',
  lunch: '☀️',
  dinner: '🌙',
  snacks: '🍿',
}

const mealTypeColors = {
  breakfast: 'primary',
  lunch: 'blue',
  dinner: 'secondary',
  snacks: 'orange',
}

const MealCard = ({ meal, onDelete, index }) => {
  const { id, meal_type, meal_name, calories, protein, carbohydrates, fat, meal_date } = meal

  return (
    <motion.div
      className="card card-hover"
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ delay: index * 0.05 }}
    >
      <div className="flex items-start gap-4">
        <div className={`w-12 h-12 rounded-xl bg-${mealTypeColors[meal_type] || 'primary'}/10 flex items-center justify-center text-2xl flex-shrink-0`}>
          {mealTypeEmojis[meal_type] || '🍽️'}
        </div>
        
        <div className="flex-1 min-w-0">
          <div className="flex justify-between items-start">
            <div>
              <h4 className="font-semibold text-dark truncate">{meal_name}</h4>
              <div className="flex items-center gap-2 mt-1">
                <span className="text-xs px-2 py-1 rounded-full bg-gray-100 text-gray-600 capitalize">
                  {meal_type}
                </span>
                {meal_date && (
                  <span className="text-xs text-gray-500">
                    {new Date(meal_date).toLocaleDateString()}
                  </span>
                )}
              </div>
            </div>
            <button
              onClick={() => onDelete(id)}
              className="p-1.5 rounded-lg bg-gray-100 text-gray-400 hover:bg-red/10 hover:text-red transition-colors flex-shrink-0"
              aria-label="Delete meal"
            >
              <FiTrash2 className="text-sm" />
            </button>
          </div>
          
          <div className="flex flex-wrap gap-3 mt-2 text-sm">
            {calories && (
              <span className="text-gray-600">🔥 {calories} kcal</span>
            )}
            {protein && (
              <span className="text-gray-600">💪 {protein}g protein</span>
            )}
            {carbohydrates && (
              <span className="text-gray-600">🍞 {carbohydrates}g carbs</span>
            )}
            {fat && (
              <span className="text-gray-600">🧈 {fat}g fat</span>
            )}
          </div>
        </div>
      </div>
    </motion.div>
  )
}

export default MealCard