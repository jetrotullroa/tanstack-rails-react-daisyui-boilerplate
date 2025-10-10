import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import { TanStackRouterVite } from '@tanstack/router-plugin/vite'
import ViteRuby from 'vite-plugin-ruby'

export default defineConfig({
  plugins: [
    TanStackRouterVite({
      routesDirectory: './app/frontend/routes',
      generatedRouteTree: './app/frontend/routeTree.gen.ts',
    }),
    ViteRuby(),
    react({
      jsxRuntime: 'automatic',
    }),
  ],
  resolve: {
    alias: {
      '~': '/app/frontend',
    },
  },
  optimizeDeps: {
    include: ['react', 'react-dom', '@tanstack/react-router', '@tanstack/react-query'],
  },
})
