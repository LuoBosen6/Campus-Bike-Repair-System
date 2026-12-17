import { getToken, handleUnauthorized } from '@/utils/auth'

// 后端地址：H5 开发走 Vite 代理；小程序需完整域名（可在微信开发者工具勾选不校验合法域名）
// #ifdef H5
export const BASE_URL = ''
// #endif
// #ifndef H5
export const BASE_URL = 'http://localhost:10003'
// #endif

/**
 * 统一请求封装，适配后端 AjaxResult：{ code, msg, data }
 */
export function request(options = {}) {
  const { url, method = 'GET', data, header = {}, skipAuthRedirect = false } = options
  const token = getToken()
  const authHeader = token ? { Authorization: 'Bearer ' + token } : {}

  return new Promise((resolve, reject) => {
    uni.request({
      url: BASE_URL + url,
      method,
      data,
      header: {
        'Content-Type': 'application/json;charset=UTF-8',
        ...authHeader,
        ...header
      },
      success: (res) => {
        const body = res.data || {}
        const businessCode = body.code
        const httpUnauthorized = res.statusCode === 401
        const businessUnauthorized = businessCode === 401

        if (httpUnauthorized || businessUnauthorized) {
          if (!skipAuthRedirect) {
            handleUnauthorized(body.msg || '登录已过期，请重新登录')
          }
          reject({
            code: 401,
            msg: body.msg || '登录已过期，请重新登录'
          })
          return
        }

        if (res.statusCode === 200 && businessCode === 200) {
          resolve(body)
          return
        }

        reject({
          code: businessCode || res.statusCode,
          msg: body.msg || '请求失败'
        })
      },
      fail: () => {
        reject({ code: -1, msg: '网络异常，请稍后重试' })
      }
    })
  })
}
