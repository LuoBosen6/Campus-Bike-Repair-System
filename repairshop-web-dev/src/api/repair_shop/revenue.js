// 收益明细 API
import request, { download } from '@/utils/request';

const BASE = '/repairshop/revenue';

export function listRevenue(params) {
  return request({ url: `${BASE}/list`, method: 'get', params });
}

export function getRevenueDetail(id) {
  return request({ url: `${BASE}/${id}`, method: 'get' });
}

export function exportRevenue(params) {
  return download(
    `${BASE}/export`,
    params,
    `收益明细_${new Date().toISOString().slice(0, 10)}.csv`
  );
}
