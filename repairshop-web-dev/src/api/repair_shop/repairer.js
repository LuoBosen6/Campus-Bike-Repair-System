// 维修人员管理 API

import request from '@/utils/request';

const BASE = '/repairshop/repairman';

export function listRepairer(params) {
  return request({ url: `${BASE}/list`, method: 'get', params });
}

export function addRepairer(data) {
  return request({ url: BASE, method: 'post', data });
}

export function updateRepairer(data) {
  return request({ url: BASE, method: 'put', data });
}

export function deleteRepairer(id) {
  return request({ url: `${BASE}/${id}`, method: 'delete' });
}
