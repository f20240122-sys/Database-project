/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        luxury: {
          50: '#FAF8F5',  // Warm alabaster
          100: '#F4EFE6', // Soft cream
          200: '#E6DCBF', // Light brass/gold
          300: '#D5C492', // Antique brass
          400: '#C2A665', // Muted gold
          500: '#AF8B3F', // Classic gold
          600: '#947130', // Rich gold
          700: '#765624', // Deep bronze
          800: '#593F1B', // Dark bronze
          900: '#3D2A12', // Charcoal bronze
        },
      },
      fontFamily: {
        sans: ['Outfit', 'Inter', 'system-ui', 'sans-serif'],
      },
      animation: {
        'fade-in': 'fadeIn 0.3s ease-out',
        'slide-up': 'slideUp 0.4s cubic-bezier(0.16, 1, 0.3, 1)',
        'pulse-subtle': 'pulseSubtle 2.5s infinite ease-in-out',
      },
      keyframes: {
        fadeIn: {
          '0%': { opacity: '0' },
          '100%': { opacity: '1' },
        },
        slideUp: {
          '0%': { transform: 'translateY(12px)', opacity: '0' },
          '100%': { transform: 'translateY(0)', opacity: '1' },
        },
        pulseSubtle: {
          '0%, 100%': { opacity: '1', transform: 'scale(1)' },
          '50%': { opacity: '0.9', transform: 'scale(0.98)' },
        }
      }
    },
  },
  plugins: [],
}
