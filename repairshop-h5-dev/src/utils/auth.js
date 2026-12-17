/**
 * 登录态持久化与鉴权跳转
 */
export const LOGIN_PAGE = '/pages/login/login'

/** 无需登录即可访问的页面 */
export const PUBLIC_PAGES = [
  LOGIN_PAGE,
  '/pages/login/register'
]

const TOKEN_KEY = 'token'
const USER_KEY = 'userInfo'
const ROLE_KEY = 'role'

let redirecting = false

export function getToken() {
  return uni.getStorageSync(TOKEN_KEY) || ''
}

export function setToken(token) {
  uni.setStorageSync(TOKEN_KEY, token || '')
}

export function getUserInfo() {
  return uni.getStorageSync(USER_KEY) || {}
}

export function setUserInfo(user, role) {
  const prev = getUserInfo()
  const next = {
    ...prev,
    ...user,
    role: role || user?.role || prev.role || ''
  }
  uni.setStorageSync(USER_KEY, next)
  if (next.role) {
    uni.setStorageSync(ROLE_KEY, next.role)
  }
  return next
}

export function getRole() {
  return uni.getStorageSync(ROLE_KEY) || getUserInfo().role || ''
}

export function clearAuth() {
  uni.removeStorageSync(TOKEN_KEY)
  uni.removeStorageSync(USER_KEY)
  uni.removeStorageSync(ROLE_KEY)
}

export function isLoggedIn() {
  return !!getToken()
}

export function displayName(user = getUserInfo()) {
  return user.name || user.account || '未设置昵称'
}

export function displayPhone(user = getUserInfo()) {
  return user.phone || '未绑定手机号'
}

/** 规范化路由路径：/pages/login/login */
export function normalizeRoute(path = '') {
  if (!path) return ''
  const route = path.split('?')[0]
  return route.startsWith('/') ? route : `/${route}`
}

export function isPublicRoute(path = '') {
  return PUBLIC_PAGES.includes(normalizeRoute(path))
}

/**
 * 清除登录态并跳转登录页（防重复跳转）
 */
export function redirectToLogin(message = '') {
  if (redirecting) return
  const pages = getCurrentPages()
  const currentRoute = pages.length ? normalizeRoute('/' + pages[pages.length - 1].route) : ''
  if (currentRoute === LOGIN_PAGE) {
    clearAuth()
    return
  }

  redirecting = true
  clearAuth()

  if (message) {
    uni.showToast({ title: message, icon: 'none', duration: 2000 })
  }

  setTimeout(() => {
    uni.reLaunch({
      url: LOGIN_PAGE,
      complete: () => {
        redirecting = false
      }
    })
  }, message ? 300 : 0)
}

/** token 失效（接口 401） */
export function handleUnauthorized(message = '登录已过期，请重新登录') {
  redirectToLogin(message)
}

/** 校验当前页面是否需要登录 */
export function checkCurrentPageAuth() {
  const pages = getCurrentPages()
  if (!pages.length) return

  const route = normalizeRoute('/' + pages[pages.length - 1].route)
  if (isPublicRoute(route)) return

  if (!isLoggedIn()) {
    redirectToLogin()
  }
}

/** 路由跳转前校验 */
export function ensureAuthForRoute(url = '') {
  const route = normalizeRoute(url)
  if (isPublicRoute(route)) return true
  if (isLoggedIn()) return true

  redirectToLogin()
  return false
}
