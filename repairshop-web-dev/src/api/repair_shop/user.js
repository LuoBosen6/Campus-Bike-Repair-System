// 用户管理 API（管理端：/repairshop/user）
import request from '@/utils/request';

const BASE = '/repairshop/user';

/** 用户列表：GET /repairshop/user/list → TableDataInfo { rows, total } */
export function listUser(params) {
  return request({ url: `${BASE}/list`, method: 'get', params });
}

/** 用户详情：GET /repairshop/user/{id} */
export function getUserDetail(id) {
  return request({ url: `${BASE}/${id}`, method: 'get' });
}
