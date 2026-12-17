// 评价与反馈管理 API
import request from '@/utils/request';

const BASE = '/repairshop/feedback';

export function listFeedback(params) {
  return request({ url: `${BASE}/list`, method: 'get', params });
}

export function getFeedbackDetail(id) {
  return request({ url: `${BASE}/${id}`, method: 'get' });
}

export function addFeedback(data) {
  return request({ url: BASE, method: 'post', data });
}

export function updateFeedback(data) {
  return request({ url: BASE, method: 'put', data });
}

export function deleteFeedback(ids) {
  return request({ url: `${BASE}/${ids}`, method: 'delete' });
}
