// src/utils/helpers.js
export const formatDate = (date) => {
  return new Date(date).toLocaleDateString('en-US', {
    year: 'numeric',
    month: 'short',
    day: 'numeric',
  })
}

export const formatTime = (time) => {
  return new Date(`1970-01-01T${time}`).toLocaleTimeString('en-US', {
    hour: 'numeric',
    minute: '2-digit',
  })
}

export const getWeekNumber = (dueDate) => {
  const now = new Date()
  const due = new Date(dueDate)
  const diff = due - now
  const days = Math.ceil(diff / (1000 * 60 * 60 * 24))
  const weeks = Math.floor((280 - days) / 7)
  return Math.min(Math.max(weeks, 1), 40)
}

export const truncateText = (text, length = 50) => {
  if (text.length <= length) return text
  return text.substring(0, length) + '...'
}

export const getBabySize = (week) => {
  const sizes = {
    1: 'Poppy Seed',
    2: 'Sesame Seed',
    3: 'Peppercorn',
    4: 'Poppy Seed',
    5: 'Apple Seed',
    6: 'Sweet Pea',
    7: 'Blueberry',
    8: 'Kidney Bean',
    9: 'Grape',
    10: 'Strawberry',
    11: 'Fig',
    12: 'Lime',
    13: 'Peach',
    14: 'Lemon',
    15: 'Apple',
    16: 'Avocado',
    17: 'Onion',
    18: 'Bell Pepper',
    19: 'Mango',
    20: 'Banana',
    21: 'Carrot',
    22: 'Spaghetti Squash',
    23: 'Grapefruit',
    24: 'Corn',
    25: 'Cauliflower',
    26: 'Eggplant',
    27: 'Cauliflower',
    28: 'Eggplant',
    29: 'Butternut Squash',
    30: 'Cabbage',
    31: 'Coconut',
    32: 'Squash',
    33: 'Pineapple',
    34: 'Cantaloupe',
    35: 'Honeydew',
    36: 'Papaya',
    37: 'Watermelon',
    38: 'Pumpkin',
    39: 'Watermelon',
    40: 'Watermelon',
  }
  return sizes[week] || 'Baby'
}

export const getBabySizeEmoji = (week) => {
  const emojis = {
    1: '🌱',
    2: '🌱',
    3: '🌱',
    4: '🌱',
    5: '🍎',
    6: '🫛',
    7: '🫐',
    8: '🫘',
    9: '🍇',
    10: '🍓',
    11: '🍈',
    12: '🍋',
    13: '🍑',
    14: '🍋',
    15: '🍎',
    16: '🥑',
    17: '🧅',
    18: '🫑',
    19: '🥭',
    20: '🍌',
    21: '🥕',
    22: '🍆',
    23: '🍊',
    24: '🌽',
    25: '🥦',
    26: '🍆',
    27: '🥦',
    28: '🍆',
    29: '🎃',
    30: '🥬',
    31: '🥥',
    32: '🎃',
    33: '🍍',
    34: '🍈',
    35: '🍈',
    36: '🍈',
    37: '🍉',
    38: '🎃',
    39: '🍉',
    40: '🍉',
  }
  return emojis[week] || '👶'
}