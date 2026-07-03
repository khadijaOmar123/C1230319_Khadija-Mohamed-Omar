export default {
  content: ['./index.html', './src/**/*.{js,jsx}'],
  theme: {
    extend: {
      colors: {
        clinic: {
          navy: '#062b55',
          blue: '#1267df',
          cyan: '#78c7ff',
          ink: '#10213f'
        }
      },
      boxShadow: {
        soft: '0 18px 45px rgba(19, 50, 86, 0.08)'
      }
    }
  },
  plugins: []
};