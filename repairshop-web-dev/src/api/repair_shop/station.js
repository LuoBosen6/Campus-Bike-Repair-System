// 维修点管理 API

import request from '@/utils/request';

const BASE = '/repairshop/station';

export function listStation(params) {
  return request({ url: `${BASE}/list`, method: 'get', params });
}

export function addStation(data) {
  return request({ url: BASE, method: 'post', data });
}

export function updateStation(data) {
  return request({ url: BASE, method: 'put', data });
}

export function deleteStation(ids) {
  return request({ url: `${BASE}/${ids}`, method: 'delete' });
}
