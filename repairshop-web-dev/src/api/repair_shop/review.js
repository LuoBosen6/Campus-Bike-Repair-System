import request from '@/utils/request';

const BASE = '/repairshop/review';
export const listReview = (params) => request({ url: `${BASE}/list`, method: 'get', params });
export const getReview = (id) => request({ url: `${BASE}/${id}`, method: 'get' });
export const deleteReview = (id) => request({ url: `${BASE}/${id}`, method: 'delete' });
