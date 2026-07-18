/** @type {import('tailwindcss').Config} */
export default {
  darkMode: 'class', // Ttambahkan baris ini
  content: [
    './resources/views/**/*.blade.php',
    './resources/js/**/*.vue',
    "./resources/**/*.vue",
  ],
  theme: {
    extend: {},
  },
  plugins: [],
}