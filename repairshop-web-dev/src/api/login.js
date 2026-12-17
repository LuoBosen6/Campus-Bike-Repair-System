import request from '@/utils/request';
import { BUS_SERVER_API } from '@/config/bus-server.api';

// 登录
export function login(data) {
  return request({
    url: BUS_SERVER_API.login,
    headers: { isToken: false },
    method: 'post',
    data,
  });
}

// 注册
export function register(data) {
  return request({
    url: BUS_SERVER_API.register,
    headers: { isToken: false },
    method: 'post',
    data,
  });
}

// 获取用户详细信息
export function getInfo() {
  return request({
    url: BUS_SERVER_API.getInfo,
    method: 'get',
  });
}

// 退出
export function logout() {
  return request({
    url: BUS_SERVER_API.logout,
    method: 'post',
  });
}

// 获取验证码
export function getVerifyCodeImg() {
  return request({
    url: BUS_SERVER_API.captchaImage,
    headers: { isToken: false },
    method: 'get',
    timeout: 20000,
  });
}
