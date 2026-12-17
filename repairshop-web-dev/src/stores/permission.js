import {defineStore} from 'pinia';
import {constantRoutes} from '@/router'
import {getRouters} from '@/api/system/menu';

/**
 * 使用meta.role判断当前用户是否有权限
 * @param roles
 * @param route
 */
function hasPermission(roles, route) {
    if (route.meta && route.meta.roles) {
        return roles.some(role => route.meta.roles.includes(role));
    } else {
        return true;
    }
}

/**
 * 递归过滤异步路由表，返回符合用户角色权限的路由表
 * @param routes asyncRoutes
 * @param roles
 */
function filterAsyncRoutes(routes, roles) {
    const res = [];
    routes.forEach(route => {
        const tmp = {...route};
        if (hasPermission(roles, tmp)) {
            if (tmp.children) {
                tmp.children = filterAsyncRoutes(tmp.children, roles);
            }
            res.push(tmp);
        }
    });

    return res;
}

// 预加载所有视图组件
const modules = import.meta.glob('../views/**/*.vue');

// 过滤异步路由
function filterAsyncRouter(asyncRouterMap, lastRouter = false, type = false) {
    return asyncRouterMap.filter(route => {
        // 检查是否是外链路由
        if (isExternalLink(route.path)) {
            // 外链路由不添加到Vue Router中，只在菜单中显示
            return false;
        }

        if (type && route.children) {
            route.children = filterChildren(route.children, lastRouter)
        }
        if (route.component) {
            // Layout ParentView 组件特殊处理
            if (route.component === 'Layout') {
                route.component = () => import('@/layout/BaseLayout.vue');
            } else if (route.component === 'ParentView') {
                route.component = () => import('@/layout/ParentView/index.vue');
            } else if (route.component === 'InnerLink') {
                route.component = () => import('@/layout/InnerLink/index.vue');
            } else {
                route.component = loadView(route.component)
            }
        }
        if (route.children && route.children.length) {
            route.children = filterAsyncRouter(route.children, route, type);
        } else {
            delete route['children']
            delete route['redirect']
        }
        return true;
    });
}

// 判断是否是外链
function isExternalLink(path) {
    return /^(https?:|mailto:|tel:)/.test(path);
}

// 过滤异步路由（用于侧边栏，保留外链）
function filterAsyncRouterForSidebar(asyncRouterMap, lastRouter = false, type = false) {
    return asyncRouterMap.filter(route => {
        if (type && route.children) {
            route.children = filterChildrenForSidebar(route.children, lastRouter)
        }
        if (route.component) {
            // Layout ParentView 组件特殊处理
            if (route.component === 'Layout') {
                route.component = () => import('@/layout/BaseLayout.vue');
            } else if (route.component === 'ParentView') {
                route.component = () => import('@/layout/ParentView/index.vue');
            } else if (route.component === 'InnerLink') {
                route.component = () => import('@/layout/InnerLink/index.vue');
            } else {
                route.component = loadView(route.component)
            }
        }
        if (route.children && route.children.length) {
            route.children = filterAsyncRouterForSidebar(route.children, route, type);
        }
        return true;
    });
}

function filterChildren(childrenMap, lastRouter = false) {
    var children = []
    childrenMap.forEach((el, index) => {
        // 跳过外链路由
        if (isExternalLink(el.path)) {
            return;
        }

        if (el.children && el.children.length) {
            if (el.component === 'ParentView' && !lastRouter) {
                el.children.forEach(c => {
                    // 跳过外链路由
                    if (isExternalLink(c.path)) {
                        return;
                    }
                    // 确保路径拼接时去除多余的斜杠
                    c.path = `${el.path}/${c.path}`.replace(/\/+/g, '/')
                    if (c.children && c.children.length) {
                        children = children.concat(filterChildren(c.children, c))
                        return
                    }
                    children.push(c)
                })
                return
            }
        }
        if (lastRouter) {
            // 确保路径拼接时去除多余的斜杠
            el.path = `${lastRouter.path}/${el.path}`.replace(/\/+/g, '/')
            if (el.children && el.children.length) {
                children = children.concat(filterChildren(el.children, el))
                return
            }
        }
        children = children.concat(el)
    })
    return children
}

function filterChildrenForSidebar(childrenMap, lastRouter = false) {
    var children = []
    childrenMap.forEach((el, index) => {
        if (el.children && el.children.length) {
            if (el.component === 'ParentView' && !lastRouter) {
                el.children.forEach(c => {
                    // 对于外链，不进行路径拼接
                    if (!isExternalLink(c.path)) {
                        // 确保路径拼接时去除多余的斜杠
                        c.path = `${el.path}/${c.path}`.replace(/\/+/g, '/')
                    }
                    if (c.children && c.children.length) {
                        children = children.concat(filterChildrenForSidebar(c.children, c))
                        return
                    }
                    children.push(c)
                })
                return
            }
        }
        if (lastRouter && !isExternalLink(el.path)) {
            // 确保路径拼接时去除多余的斜杠
            el.path = `${lastRouter.path}/${el.path}`.replace(/\/+/g, '/')
            if (el.children && el.children.length) {
                children = children.concat(filterChildrenForSidebar(el.children, el))
                return
            }
        }
        children = children.concat(el)
    })
    return children
}

// 路由懒加载
export const loadView = (view) => {
    if (!view) {
        return () => import('../views/error/404.vue');
    }
    const normalized = String(view).replace(/^\/+/, '').replace(/\.vue$/i, '');
    const candidates = [
        normalized,
        `${normalized}/index`,
        normalized.replace(/\/index$/, '')
    ];

    for (const path in modules) {
        const dir = path.split('views/')[1].split('.vue')[0];
        if (candidates.includes(dir)) {
            return () => modules[path]();
        }
    }

    console.warn(`[permission] 未找到视图组件: ${view}`);
    return () => import('../views/error/404.vue');
}

/**
 * 清洗后端菜单路由，避免 path 为 null/undefined 导致 addRoute 报错
 * @param {import('vue-router').RouteRecordRaw[]} routes
 * @param {boolean} [isTopLevel=true]
 * @returns {import('vue-router').RouteRecordRaw[]}
 */
export function sanitizeRoutes(routes, isTopLevel = true) {
    if (!Array.isArray(routes)) return [];

    return routes
        .filter((route) => route && typeof route === 'object')
        .map((route) => {
            const next = { ...route };

            if (next.path == null) {
                next.path = isTopLevel ? '/' : '';
            } else {
                next.path = String(next.path);
            }

            // 顶级路由必须是绝对路径（外链除外）
            if (isTopLevel && next.path && !next.path.startsWith('/') && !isExternalLink(next.path)) {
                next.path = `/${next.path}`;
            }

            if ('alias' in next && (next.alias == null || next.alias === '')) {
                delete next.alias;
            }

            if (Array.isArray(next.children)) {
                next.children = sanitizeRoutes(next.children, false);
                if (next.children.length === 0) {
                    delete next.children;
                    delete next.redirect;
                }
            }

            return next;
        })
        .filter((route) => {
            // 顶级仍无有效 path 的丢弃
            if (isTopLevel && (route.path == null || route.path === '')) {
                return false;
            }
            return true;
        });
}

/**
 * 安全注册动态路由
 * @param {import('vue-router').Router} router
 * @param {import('vue-router').RouteRecordRaw[]} routes
 */
export function addAccessRoutes(router, routes) {
    const prepared = sanitizeRoutes(routes)
        .map((route) => normalizeRootLayoutRoute(route))
        .filter(Boolean);

    prepared.forEach((route) => {
        try {
            // 与静态路由同 path/name 时先移除，避免冲突导致匹配异常
            if (route.name && router.hasRoute(route.name)) {
                router.removeRoute(route.name);
            }
            router.addRoute(route);
        } catch (error) {
            console.error('动态路由注册失败:', route?.path, error);
        }
    });

    // 动态路由注册完成后再挂兜底 404，避免前置 catch-all 吞掉业务路由
    if (!router.hasRoute('CatchAllNotFound')) {
        router.addRoute({
            path: '/:pathMatch(.*)*',
            name: 'CatchAllNotFound',
            redirect: '/404',
            hidden: true
        });
    }
}

/**
 * 后端根 Layout（path: `/`）会与静态 `/` 重定向冲突。
 * 若仅有首页子节点则跳过注册（走配置的 homePath）；否则保留非首页子路由。
 */
function normalizeRootLayoutRoute(route) {
    if (!route || (route.path !== '/' && route.path !== '')) {
        return route;
    }

    const children = Array.isArray(route.children) ? route.children : [];
    const isHomeChild = (child) => {
        const p = child?.path == null ? '' : String(child.path);
        const title = child?.meta?.title;
        return (
            !p ||
            p === 'index' ||
            p === 'workbench' ||
            p === 'home' ||
            title === '工作台' ||
            title === '首页' ||
            title === '主页'
        );
    };

    const businessChildren = children.filter((child) => !isHomeChild(child));
    if (businessChildren.length === 0) {
        // 纯首页节点：不注册，避免覆盖 `/` 重定向；点击工作台时跳配置首页
        return null;
    }

    return {
        ...route,
        path: '/',
        children: businessChildren
    };
}

/**
 * 过滤菜单展示项：hidden 的静态路由（如写死的工作台）永不进入侧栏/顶栏
 * @param {any[]} routes
 * @returns {any[]}
 */
export function filterVisibleMenus(routes) {
    if (!Array.isArray(routes)) return [];
    return routes
        .filter((route) => route && !route.hidden && !route.meta?.hidden)
        .map((route) => {
            const next = { ...route };
            if (Array.isArray(next.children) && next.children.length) {
                next.children = filterVisibleMenus(next.children);
                if (next.children.length === 0) {
                    delete next.children;
                }
            }
            return next;
        });
}

// 动态路由遍历，验证是否具备权限
export function filterDynamicRoutes(routes) {
    const res = []
    routes.forEach(route => {
        if (route.permissions) {
            if (auth.hasPermiOr(route.permissions)) {
                res.push(route)
            }
        } else if (route.roles) {
            if (auth.hasRoleOr(route.roles)) {
                res.push(route)
            }
        }
    })
    return res
}

export const usePermissionStore = defineStore('permission', {
    state: () => ({
        routes: [],
        addRoutes: [],
        defaultRoutes: [],
        topbarRouters: [],
        sidebarRouters: []
    }),

    actions: {
        setRoutes(routes) {
            this.addRoutes = routes;
            this.routes = constantRoutes.concat(routes);
        },
        setDefaultRoutes(routes) {
            // 不把 constantRoutes 里的静态首页拼进菜单数据
            this.defaultRoutes = filterVisibleMenus(routes);
        },
        setTopbarRoutes(routes) {
            this.topbarRouters = filterVisibleMenus(routes);
        },
        setSidebarRouters(routes) {
            this.sidebarRouters = filterVisibleMenus(routes);
        },

        generateRoutes() {
            return new Promise((resolve, reject) => {
                // 仅使用后端 getRouters，按当前用户角色返回菜单（不使用前端写死菜单）
                getRouters().then(res => {
                    const menuData = Array.isArray(res.data) ? res.data : [];
                    const sdata = JSON.parse(JSON.stringify(menuData));
                    const rdata = JSON.parse(JSON.stringify(menuData));
                    const defaultData = JSON.parse(JSON.stringify(menuData));

                    // 侧边栏路由保留外链，用于菜单显示 - 注意传入 type=true
                    const sidebarRoutes = sanitizeRoutes(filterAsyncRouterForSidebar(sdata, false, true));
                    // Vue Router路由过滤掉外链，避免路由错误
                    const rewriteRoutes = sanitizeRoutes(filterAsyncRouter(rdata, false, true));
                    const defaultRoutes = sanitizeRoutes(filterAsyncRouterForSidebar(defaultData, false, true));
                    this.setRoutes(rewriteRoutes)
                    this.setSidebarRouters(sidebarRoutes)
                    this.setDefaultRoutes(defaultRoutes)
                    this.setTopbarRoutes(defaultRoutes)
                    console.log('生成的路由:', rewriteRoutes);
                    console.log('侧边栏路由:', this.sidebarRouters);
                    resolve(rewriteRoutes);
                }).catch(reject);
            });
        }
    }
});
