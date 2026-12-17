import { request } from '@/utils/request'

export const createWorkOrder = (data) => request({ url: '/h5/workOrder', method: 'POST', data })
export const listMyWorkOrders = (params = {}) => request({ url: '/h5/workOrder/my', method: 'GET', data: params })
export const getMyWorkOrder = (id) => request({ url: `/h5/workOrder/${id}`, method: 'GET' })
export const getMyWorkOrderLogs = (id) => request({ url: `/h5/workOrder/${id}/logs`, method: 'GET' })
export const cancelMyWorkOrder = (id) => request({ url: `/h5/workOrder/${id}/cancel`, method: 'PUT' })
export const confirmMyWorkOrder = (id) => request({ url: `/h5/workOrder/${id}/confirm`, method: 'PUT' })

export const listMasterWorkOrders = (params = {}) => request({ url: '/h5/master/workOrder/list', method: 'GET', data: params })
export const getMasterWorkOrder = (id) => request({ url: `/h5/master/workOrder/${id}`, method: 'GET' })
export const acceptWorkOrder = (id) => request({ url: `/h5/master/workOrder/${id}/accept`, method: 'PUT' })
export const arriveWorkOrder = (id) => request({ url: `/h5/master/workOrder/${id}/arrive`, method: 'PUT' })
export const completeWorkOrder = (id, data) => request({ url: `/h5/master/workOrder/${id}/complete`, method: 'PUT', data })
