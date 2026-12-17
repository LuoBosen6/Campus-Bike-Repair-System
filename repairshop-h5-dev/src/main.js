import { createSSRApp } from 'vue'
import App from './App.vue'
import { setupAuthGuard } from '@/utils/authGuard'

export function createApp() {
  setupAuthGuard()
  const app = createSSRApp(App)
  return {
    app
  }
}
