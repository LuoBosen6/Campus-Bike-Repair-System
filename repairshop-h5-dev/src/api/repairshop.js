import { request } from '@/utils/request'

export const listStations = (params = {}) => request({ url: '/h5/resource/stations', method: 'GET', data: params })

export const listParts = (params = {}) => request({ url: '/h5/resource/parts', method: 'GET', data: params })
export const getPart = (id) => request({ url: `/h5/resource/parts/${id}`, method: 'GET' })
export const addPart = (data) => request({ url: '/h5/resource/parts', method: 'POST', data })
export const updatePart = (data) => request({ url: '/h5/resource/parts', method: 'PUT', data })

export const listRepairmen = (params = {}) => request({ url: '/h5/resource/repairmen', method: 'GET', data: params })
export const getRepairman = (id) => request({ url: `/h5/resource/repairmen/${id}`, method: 'GET' })
export const addRepairman = (data) => request({ url: '/h5/resource/repairmen', method: 'POST', data })
export const updateRepairman = (data) => request({ url: '/h5/resource/master/settings', method: 'PUT', data })
export const updateManagedRepairman = (data) => request({ url: '/h5/resource/repairmen', method: 'PUT', data })
export const deleteRepairman = (id) => request({ url: `/h5/resource/repairmen/${id}`, method: 'DELETE' })

export const submitReview = (data) => request({ url: '/h5/review', method: 'POST', data })
export const listMasterReviews = (params = {}) => request({ url: '/h5/master/reviews', method: 'GET', data: params })
export const listMasterBills = (params = {}) => request({ url: '/h5/master/bills', method: 'GET', data: params })
export const getMasterBillsSummary = (params = {}) => request({ url: '/h5/master/bills/summary', method: 'GET', data: params })
