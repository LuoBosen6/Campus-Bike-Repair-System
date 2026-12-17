// 公告管理 API

import request from '@/utils/request';

const BASE = '/repairshop/notice';

export function listNotice(params) {
  return request({ url: `${BASE}/list`, method: 'get', params });
}

export function addNotice(data) {
  return request({ url: BASE, method: 'post', data });
}

export function updateNotice(data) {
  return request({ url: BASE, method: 'put', data });
}

export function deleteNotice(ids) {
  return request({ url: `${BASE}/${ids}`, method: 'delete' });
}
