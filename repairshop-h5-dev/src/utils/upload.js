import { getToken, handleUnauthorized } from '@/utils/auth'

const UPLOAD_API_PREFIX = (import.meta.env.VITE_APP_UPLOAD_FILE_API || '/uploadFile-api').replace(/\/$/, '')
const UPLOAD_SERVER = (import.meta.env.VITE_UPLOAD_SERVER || 'http://localhost:10003').replace(/\/$/, '')

/**
 * 上传地址：
 * - H5 开发：/uploadFile-api/common/upload（Vite 代理到本地后端）
 * - 小程序等：直连线上文件服务
 */
export function getUploadUrl() {
  // #ifdef H5
  return `${UPLOAD_API_PREFIX}/common/upload`
  // #endif
  // #ifndef H5
  return `${UPLOAD_SERVER}/common/upload`
  // #endif
}

/**
 * 上传单个本地文件，返回可访问 url（或 fileName）
 * @param {string} filePath uni.chooseImage 得到的临时路径
 */
export function uploadFile(filePath) {
  const token = getToken()
  return new Promise((resolve, reject) => {
    uni.uploadFile({
      url: getUploadUrl(),
      filePath,
      name: 'file',
      header: token ? { Authorization: 'Bearer ' + token } : {},
      success: (res) => {
        let body = res.data
        try {
          body = typeof body === 'string' ? JSON.parse(body) : body
        } catch (e) {
          reject({ code: -1, msg: '上传响应解析失败' })
          return
        }

        if (body?.code === 401) {
          handleUnauthorized(body.msg || '登录已过期，请重新登录')
          reject({ code: 401, msg: body.msg || '登录已过期' })
          return
        }

        if (res.statusCode === 200 && body?.code === 200) {
          const url = body.url || body.fileName || body.data?.url || ''
          if (!url) {
            reject({ code: -1, msg: '上传成功但未返回文件地址' })
            return
          }
          resolve(url)
          return
        }

        reject({ code: body?.code || res.statusCode, msg: body?.msg || '上传失败' })
      },
      fail: () => {
        reject({ code: -1, msg: '网络异常，上传失败' })
      }
    })
  })
}

/**
 * 批量上传本地图片
 * @param {string[]} filePaths
 */
export async function uploadFiles(filePaths = []) {
  const urls = []
  for (const path of filePaths) {
    if (/^https?:\/\//i.test(path) || path.startsWith('/profile/') || path.startsWith('/upload/')) {
      urls.push(path)
      continue
    }
    urls.push(await uploadFile(path))
  }
  return urls
}
