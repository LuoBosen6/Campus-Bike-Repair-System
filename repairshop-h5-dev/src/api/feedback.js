import { request } from '@/utils/request'

/** H5 反馈：用户身份与角色由后端 Token 判定，前端不提交可信身份字段。 */
export function submitFeedback(data) {
  return request({
    url: '/h5/feedback',
    method: 'POST',
    data
  })
}

export function listMyFeedback(params = {}) {
  return request({ url: '/h5/feedback/my', method: 'GET', data: params })
}
