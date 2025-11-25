/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    "./app/components/**/*.{html,erb,rb}",
    "./app/javascript/**/*.{js,jsx}"
  ],
  theme: { extend: {} },
  plugins: [require("daisyui")],
  daisyui: { themes: true },
}
