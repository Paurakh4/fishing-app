/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      fontFamily: {
        sans: ['Roboto', 'sans-serif'],
      },
      colors: {
        primary: {
          50: '#eef8ff',
          100: '#d9efff',
          200: '#bce2ff',
          300: '#8eccff',
          400: '#59adff',
          500: '#2d89ff',
          600: '#0d66eb',
          700: '#003D5C', // Main Brand Color
          800: '#08406f',
          900: '#0c365b',
          950: '#08223d',
        },
        secondary: {
          50: '#f1f9ec',
          100: '#dfeecf',
          200: '#c5e1a4',
          300: '#a3d172',
          400: '#82be44',
          500: '#64a226',
          600: '#4d821b',
          700: '#2D5016', // Main Secondary Color
          800: '#325117',
          900: '#2a4316',
          950: '#142507',
        },
        accent: {
          50: '#fff3ec',
          100: '#ffe4d3',
          200: '#ffc9a8',
          300: '#ffa676',
          400: '#ff7d42',
          500: '#FF6B35', // Main Accent Color
          600: '#f04b12',
          700: '#c7360c',
          800: '#9e2b0f',
          900: '#7f2610',
          950: '#451005',
        },
        surface: {
          50: '#f8f9fa',
          100: '#f1f3f5',
          200: '#e9ecef',
          300: '#dee2e6',
          400: '#ced4da',
          500: '#adb5bd',
          600: '#868e96',
          700: '#495057',
          800: '#343a40',
          900: '#212529',
          950: '#121212',
        }
      },
      borderRadius: {
        '4xl': '2rem',
        '5xl': '2.5rem',
      },
      boxShadow: {
        'soft': '0 4px 20px -2px rgba(0, 0, 0, 0.05)',
      }
    },
  },
  plugins: [],
}
