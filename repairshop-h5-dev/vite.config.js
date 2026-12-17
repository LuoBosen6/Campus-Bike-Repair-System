import { defineConfig, loadEnv } from 'vite'
import uni from '@dcloudio/vite-plugin-uni'

export default defineConfig(({ mode }) => {
  const env = loadEnv(mode, process.cwd(), '')
  const proxyTarget = env.VITE_PROXY_TARGET || 'http://localhost:10003'
  const uploadProxyTarget = env.VITE_UPLOAD_PROXY_TARGET || 'http://localhost:10003'
  const uploadApi = (env.VITE_APP_UPLOAD_FILE_API || '/uploadFile-api').replace(/\/$/, '')

  return {
    plugins: [uni()],
    server: {
      host: true,
      port: 3002,
      strictPort: true,
      proxy: {
        '/h5': {
          target: proxyTarget,
          changeOrigin: true
        },
        '/repairshop': {
          target: proxyTarget,
          changeOrigin: true
        },
        // /uploadFile-api -> 本地后端 /common/upload（上线时由网关转发到文件服务）
        [uploadApi]: {
          target: uploadProxyTarget,
          changeOrigin: true,
          secure: false,
          rewrite: (path) => path.replace(new RegExp(`^${uploadApi}`), '')
        }
      }
    }
  }
})
