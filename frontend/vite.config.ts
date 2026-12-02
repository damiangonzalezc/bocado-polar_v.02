/// <reference types="vitest/config" />
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react-swc'

// https://vite.dev/config/
export default defineConfig({
  plugins: [react()],
  server: {
    port: 5173,
    open: true,
  },
  test: {
    globals: true,
    environment: 'jsdom',
    setupFiles: './src/tests/setupTests.ts',
    css: false,
    coverage: {
      provider: 'v8',
      reporter: ['text', 'html'],
      // Cobertura del registro y del inicio de sesión
      include: [
        'src/pages/Login.tsx',
        'src/pages/Register.tsx',
        'src/services/validationService.ts',
        'src/services/navigationService.ts',
        'src/hooks/useForm.ts',
        'src/components/FormField.tsx',
        'src/components/FormSummary.tsx',
      ],
    },
  },
})
