import { ref, computed } from 'vue'
import request from '@/utils/request'

// ─── 纯工具函数 ──────────────────────────────────────────────────────────────

function findPathByCode(flatList, targetCode, options = {}) {
  const { codeField = 'code', parentField = 'parentCode', rootValue = '0' } = options
  const map = new Map(flatList.map(item => [String(item[codeField]), item]))
  const path = []
  let cur = map.get(String(targetCode))
  while (cur) {
    path.unshift(String(cur[codeField]))
    const pid = cur[parentField]
    if (pid === rootValue || pid === null || pid === undefined || String(pid) === String(rootValue)) break
    cur = map.get(String(pid))
    if (!cur) break
  }
  return path
}

function buildTreeFromFlat(flatList, options = {}) {
  const { codeField = 'code', nameField = 'name', parentField = 'parentCode', rootValue = '0' } = options
  const nodeMap = {}
  const roots = []
  for (const item of flatList) {
    const key = String(item[codeField])
    nodeMap[key] = { label: item[nameField], value: key, _pid: String(item[parentField]), children: [] }
  }
  for (const node of Object.values(nodeMap)) {
    if (node._pid === String(rootValue)) roots.push(node)
    else if (nodeMap[node._pid]) nodeMap[node._pid].children.push(node)
  }
  function clean(arr) {
    return arr.map(({ _pid, children, ...rest }) =>
      children.length ? { ...rest, children: clean(children) } : rest,
    )
  }
  return clean(roots)
}

function getNamesByPath(flatList, codePath, options = {}) {
  const { codeField = 'code', nameField = 'name' } = options
  const map = new Map(flatList.map(item => [String(item[codeField]), item]))
  return codePath.map(code => map.get(String(code))?.[nameField] || String(code))
}

// ─── 全局单例缓存（模块级，全局只请求一次） ──────────────────────────────────

const _classificationList = ref([])
let _classificationLoading = null

const _provinceList = ref([])
let _provinceLoading = null

// ─── 职位类别 ────────────────────────────────────────────────────────────────

/**
 * 职位类别共享数据
 * - ensureLoaded()   在 onMounted 里调用一次即可
 * - getLabel(code)   code → "大类 / 小类"；若已是可读文本则原样返回
 */
export function useClassification() {
  const ensureLoaded = () => {
    if (_classificationList.value.length) return Promise.resolve()
    if (_classificationLoading) return _classificationLoading
    _classificationLoading = request({
      url: '/system/classification/list',
      method: 'get',
      params: { pageSize: 9999 },
    }).then(res => {
      _classificationList.value = res.rows || res.data || []
    }).catch(() => {}).finally(() => {
      _classificationLoading = null
    })
    return _classificationLoading
  }

  const getLabel = (value) => {
    if (!value && value !== 0) return '-'
    if (!_classificationList.value.length) return String(value)
    const path = findPathByCode(_classificationList.value, value, { parentField: 'parentCode', rootValue: '0' })
    if (!path.length) return String(value)
    return getNamesByPath(_classificationList.value, path).join(' / ')
  }

  // 返回 cascader v-model 所需的完整 code 路径数组，如 ['001', '001001']
  const getPath = (value) => {
    if (!value && value !== 0) return []
    return findPathByCode(_classificationList.value, value, { parentField: 'parentCode', rootValue: '0' })
  }

  const treeOptions = computed(() =>
    buildTreeFromFlat(_classificationList.value, { parentField: 'parentCode', rootValue: '0' }),
  )

  return { list: _classificationList, ensureLoaded, getLabel, getPath, treeOptions }
}

// ─── 工作城市 ────────────────────────────────────────────────────────────────

/**
 * 省市区共享数据
 * - ensureLoaded()   在 onMounted 里调用一次即可
 * - getLabel(id)     id → "省 / 市 / 区"；若已是可读文本则原样返回
 */
export function useProvinces() {
  const ensureLoaded = () => {
    if (_provinceList.value.length) return Promise.resolve()
    if (_provinceLoading) return _provinceLoading
    _provinceLoading = request({
      url: '/system/system/provinces/list',
      method: 'get',
      params: { pageSize: 9999 },
    }).then(res => {
      _provinceList.value = res.rows || res.data || []
    }).catch(() => {}).finally(() => {
      _provinceLoading = null
    })
    return _provinceLoading
  }

  const getLabel = (value) => {
    if (!value && value !== 0) return '-'
    if (!_provinceList.value.length) return String(value)
    const path = findPathByCode(_provinceList.value, value, { codeField: 'id', parentField: 'parentId', rootValue: 0 })
    if (!path.length) return String(value)
    return getNamesByPath(_provinceList.value, path, { codeField: 'id' }).join(' / ')
  }

  // 返回 cascader v-model 所需的完整 id 路径数组，如 ['110000', '110100', '110101']
  const getPath = (value) => {
    if (!value && value !== 0) return []
    return findPathByCode(_provinceList.value, value, { codeField: 'id', parentField: 'parentId', rootValue: 0 })
  }

  const treeOptions = computed(() =>
    buildTreeFromFlat(_provinceList.value, { codeField: 'id', parentField: 'parentId', rootValue: 0 }),
  )

  return { list: _provinceList, ensureLoaded, getLabel, getPath, treeOptions }
}
