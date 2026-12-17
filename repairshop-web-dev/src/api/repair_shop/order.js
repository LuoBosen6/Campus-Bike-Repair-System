// 工单管理 API

import request from '@/utils/request';

const BASE = '/repairshop/order';

export function listOrder(params) {
  return request({ url: `${BASE}/list`, method: 'get', params });
}

export function getOrderDetail(orderId) {
  return request({ url: `${BASE}/${orderId}`, method: 'get' });
}

export function addOrder(data) {
  return request({ url: BASE, method: 'post', data });
}

export function updateOrder(data) {
  return request({ url: BASE, method: 'put', data });
}

export function deleteOrder(ids) {
  return request({ url: `${BASE}/${ids}`, method: 'delete' });
}

export function getOrderStatistics() {
  return request({ url: `${BASE}/statistics`, method: 'get' });
}
