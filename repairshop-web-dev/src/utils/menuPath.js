import { ROUTER_CONFIG, isHomePath } from '@/config/system.config';
import { isExternal } from '@/utils/bearjia.js';

/**
 * 拼接菜单父子 path，兼容空 path / index 首页形态
 * @param {string} [parentPath]
 * @param {string} [childPath]
 * @returns {string}
 */
export function joinMenuPath(parentPath = '', childPath = '') {
  const parent = parentPath == null ? '' : String(parentPath);
  const child = childPath == null ? '' : String(childPath);

  if (isExternal(child)) return child;
  if (child.startsWith('/')) return child.replace(/\/+/g, '/') || '/';

  if (!child) {
    if (!parent || parent === '/') return '/';
    return parent.startsWith('/') ? parent : `/${parent}`;
  }

  if (!parent || parent === '/') {
    return `/${child}`.replace(/\/+/g, '/');
  }

  const normalizedParent = parent.startsWith('/') ? parent : `/${parent}`;
  return `${normalizedParent}/${child}`.replace(/\/+/g, '/');
}

/**
 * 将菜单点击参数解析为可导航的真实路径
 * @param {string} [fatherPath]
 * @param {string} [menuPath]
 * @param {string} [menuTitle]
 * @returns {string}
 */
export function resolveMenuNavigatePath(fatherPath, menuPath, menuTitle) {
  if (menuPath && isExternal(menuPath)) {
    return menuPath;
  }

  const parent = fatherPath == null ? '' : String(fatherPath);
  const child = menuPath == null ? '' : String(menuPath);
  const title = menuTitle == null ? '' : String(menuTitle);

  // 工作台/首页：后端常返回 path:'/' + 子 path:'' 或 'index'
  const isRootParent = !parent || parent === '/';
  const isIndexChild = !child || child === 'index' || child === 'workbench' || child === 'home';
  const titleLooksHome = title === ROUTER_CONFIG.homeTitle || title === '首页' || title === '主页';

  if (titleLooksHome && (isRootParent || isIndexChild || isHomePath(child) || child === '')) {
    return ROUTER_CONFIG.homePath;
  }

  if (isRootParent && isIndexChild) {
    return ROUTER_CONFIG.homePath;
  }

  if (child && (isHomePath(child) || child === ROUTER_CONFIG.homePath)) {
    return ROUTER_CONFIG.homePath;
  }

  const fullPath = joinMenuPath(parent, child);
  if (!fullPath || fullPath === '/') {
    return ROUTER_CONFIG.homePath;
  }

  if (isHomePath(fullPath)) {
    return ROUTER_CONFIG.homePath;
  }

  return fullPath;
}

/**
 * 解析三级菜单路径
 */
export function resolveThreeLevelMenuPath(greatFatherPath, fatherPath, menuPath) {
  if (menuPath && isExternal(menuPath)) return menuPath;
  if (menuPath && String(menuPath).startsWith('/')) {
    return String(menuPath).replace(/\/+/g, '/');
  }

  // 扁平化后，二级 path 常已是完整路径（如 system/user）
  const father = fatherPath == null ? '' : String(fatherPath);
  const child = menuPath == null ? '' : String(menuPath);
  const great = greatFatherPath == null ? '' : String(greatFatherPath);

  if (father.includes('/') && !father.startsWith('/')) {
    return joinMenuPath(`/${father}`, child);
  }
  if (father.startsWith('/')) {
    return joinMenuPath(father, child);
  }

  return joinMenuPath(joinMenuPath(great, father), child);
}
