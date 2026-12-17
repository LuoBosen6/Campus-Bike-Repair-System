// 工作台 API

import request from '@/utils/request';

export function getDashboardData() {
  return request({ url: '/repairshop/workbench/dashboard', method: 'get' });
}
