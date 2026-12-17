import {
  ensureAuthForRoute,
  checkCurrentPageAuth,
  isLoggedIn,
  getRole
} from '@/utils/auth'

function createNavigateInterceptor() {
  return {
    invoke(args) {
      const url = args?.url || ''
      if (!ensureAuthForRoute(url)) {
        return false
      }
      return true
    }
  }
}

/**
 * 注册全局路由拦截：未登录禁止进入业务页
 */
export function setupAuthGuard() {
  const interceptor = createNavigateInterceptor()
  ;['navigateTo', 'redirectTo', 'reLaunch', 'switchTab'].forEach((method) => {
    uni.addInterceptor(method, interceptor)
  })
}

/**
 * 应用启动：已登录则进首页；当前在非公开页且无 token 则踢回登录
 */
export function handleAppLaunch() {
  if (!isLoggedIn()) {
    checkCurrentPageAuth()
    return
  }

  const pages = getCurrentPages()
  const currentRoute = pages.length ? '/' + pages[pages.length - 1].route : ''
  const isOnLoginFlow = currentRoute.includes('/pages/login/')

  if (isOnLoginFlow) {
    const role = getRole()
    const targetUrl = role === 'master' ? '/pages/master/home' : '/pages/student/home'
    uni.reLaunch({ url: targetUrl })
  }
}
