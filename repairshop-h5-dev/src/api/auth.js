import { request } from '@/utils/request'
import { getRole } from '@/utils/auth'

/** 发送注册短信验证码：POST /h5/auth/sms?phone= */
export function sendSms(phone) {
  return request({
    url: `/h5/auth/sms?phone=${encodeURIComponent(phone)}`,
    method: 'POST'
  })
}

/** 用户注册：POST /h5/auth/register  body: { phone, code } */
export function register(data) {
  return request({
    url: '/h5/auth/register',
    method: 'POST',
    data
  })
}

/** 用户登录：POST /h5/auth/login  body: { phone, code } */
export function login(data) {
  return request({
    url: '/h5/auth/login',
    method: 'POST',
    data
  })
}

/** 退出登录：POST /h5/auth/logout */
export function logout() {
  return request({
    url: '/h5/auth/logout',
    method: 'POST'
  })
}

/** 获取当前登录用户：GET /h5/auth/info?role= */
export function getUserInfoApi(role) {
  const currentRole = role || getRole() || 'users'
  return request({
    url: `/h5/auth/info?role=${encodeURIComponent(currentRole)}`,
    method: 'GET'
  })
}
