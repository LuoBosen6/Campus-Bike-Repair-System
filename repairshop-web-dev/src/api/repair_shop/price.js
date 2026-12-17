// 价格管理 API：服务定价（type=0）、配件库（type=1）、救援费规则（type=2）共用同一套接口，
// 由请求参数 / 请求体里的 type 区分；对应页面 views/repair_shop/price/index.vue。
import request from '@/utils/request';

const BASE = '/repairshop/price';

/** 列表查询：type、partName（模糊）、partCategory、status 均为可选条件 */
export function listPrice(params) {
  return request({ url: `${BASE}/list`, method: 'get', params });
}

/** 明细查询：按主键取单条（当前页面未使用） */
export function getPriceDetail(id) {
  return request({ url: `${BASE}/${id}`, method: 'get' });
}

/** 新增：body 需带 type 以及名称、价格等字段 */
export function addPrice(data) {
  return request({ url: BASE, method: 'post', data });
}

/** 更新：body 需带 priceId，只提交需要变更的字段；
 *  上架/下架（只传 status）与配件补货（只传 stock）也复用此接口 */
export function updatePrice(data) {
  return request({ url: BASE, method: 'put', data });
}

/** 批量删除（后端为逻辑删除）：ids 可传数组或逗号分隔的字符串 */
export function deletePrice(ids) {
  return request({ url: `${BASE}/${ids}`, method: 'delete' });
}
