/** @type {import('tailwindcss').Config} */
export default {
  content: [
    './app/frontend/**/*.{js,jsx,ts,tsx}',
  ],
  theme: {
    extend: {
      fontFamily: {
        sans: ['Host Grotesk', 'sans-serif'],
      },
    },
  },
  plugins: [require('daisyui')],
  daisyui: {
    themes: [
      {
        tanstack: {
          "primary": "#18181b",
          "secondary": "#71717a",
          "accent": "#22c55e",
          "neutral": "#27272a",
          "base-100": "#ffffff",
          "base-200": "#f4f4f5",
          "base-300": "#e4e4e7",
          "info": "#3b82f6",
          "success": "#22c55e",
          "warning": "#f59e0b",
          "error": "#ef4444",
        },
      },
    ],
  },
}
