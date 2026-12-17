// @ts-check

import { createRouter, createWebHistory } from 'vue-router';
import NProgress from 'nprogress';
import 'nprogress/nprogress.css';
import { getToken } from '@/utils/auth.js';
import { useUserStore } from '@/stores/user';
import { usePermissionStore, addAccessRoutes } from '@/stores/permission';
import { notification } from 'ant-design-vue';
import { constantRoutes } from './routes';
import { ROUTER_CONFIG } from '@/config/system.config';

// 创建路由实例
const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: /** @type {import('vue-router').RouteRecordRaw[]} */ (constantRoutes),
  scrollBehavior: () => ({ top: 0 })
});

// 白名单（精确路径）
const whiteList = ['/login', '/login2', '/login3', '/auth-redirect', '/register'];
// 白名单（前缀匹配，用于动态路由）
const whiteListPrefixes = [];

// 保存页面状态
/** @param {import('vue-router').RouteLocationNormalized} from */
const savePageState = (from) => {
  const currentState = {
    scrollPosition: window.scrollY
  };
  sessionStorage.setItem(`pageState_${from.fullPath}`, JSON.stringify(currentState));
};

// 恢复页面状态
/** @param {import('vue-router').RouteLocationNormalized} to */
const restorePageState = (to) => {
  const savedState = sessionStorage.getItem(`pageState_${to.fullPath}`);
  if (savedState) {
    const state = JSON.parse(savedState);
    window.scrollTo(0, state.scrollPosition);
  }
};

// 路由守卫
router.beforeEach(async (to, from, next) => {
  NProgress.start();
  const hasToken = getToken();

  if (hasToken) {
    const userStore = useUserStore();
    const permissionStore = usePermissionStore();
    
    if (to.path === '/login') {
      next({ path: ROUTER_CONFIG.homePath });
      NProgress.done();
    } else {
      if (userStore.roles.length === 0) {
        try {
          await userStore.getInfo();
          /** @type {import('vue-router').RouteRecordRaw[]} */
          const accessRoutes = await permissionStore.generateRoutes();
          if (!accessRoutes || accessRoutes.length === 0) {
            userStore.fedLogout();
            notification.error({ message: '错误', description: '未获取到菜单权限，请联系管理员' });
            next(`/login?redirect=${to.path}`);
            NProgress.done();
            return;
          }
          addAccessRoutes(router, accessRoutes);
          next({ ...to, replace: true });
        } catch (error) {
          // 守卫内只做本地清理，不发网络请求，保证 next() 一定被调用（W-04）
          userStore.fedLogout();
          notification.error({
            message: '错误',
            description: '获取用户信息失败，请重新登录'
          });
          next(`/login?redirect=${to.path}`);
          NProgress.done();
        }
      } else {
        // 忽略 catch-all，判断真实业务路由是否存在
        const hasExactRoute =
          (to.name && to.name !== 'CatchAllNotFound' && router.hasRoute(to.name)) ||
          router.getRoutes().some(
            (route) => route.name !== 'CatchAllNotFound' && route.path === to.path
          );

        if (!hasExactRoute) {
          try {
            /** @type {import('vue-router').RouteRecordRaw[]} */
            const accessRoutes = await permissionStore.generateRoutes();
            if (!accessRoutes || accessRoutes.length === 0) {
              userStore.fedLogout();
              notification.error({ message: '错误', description: '未获取到菜单权限，请联系管理员' });
              next(`/login?redirect=${to.path}`);
              NProgress.done();
              return;
            }
            addAccessRoutes(router, accessRoutes);

            const resolved = router.resolve(to);
            const stillMissing = !resolved.matched.some((m) => m.name !== 'CatchAllNotFound');
            if (stillMissing) {
              next({ path: '/404', replace: true });
              NProgress.done();
              return;
            }
            next({ ...to, replace: true });
          } catch (error) {
            console.error('重新生成路由时出错:', error);
            userStore.fedLogout();
            notification.error({
              message: '错误',
              description: '重新生成路由失败，请重新登录'
            });
            next(`/login?redirect=${to.path}`);
            NProgress.done();
          }
        } else {
          next();
        }
      }
    }
  } else {
    if (whiteList.indexOf(to.path) !== -1 || whiteListPrefixes.some(prefix => to.path.startsWith(prefix))) {
      next();
    } else {
      next(`/login?redirect=${to.path}`);
      NProgress.done();
    }
  }
});

// 错误处理
router.onError((error) => {
  console.error('路由错误:', error);
  notification.error({
    message: '页面加载失败',
    description: '请检查网络连接或刷新页面重试'
  });
});

// 路由后置守卫
router.afterEach((to, from) => {
  if (from.name) {
    savePageState(from);
  }
  
  if (to.name) {
    restorePageState(to);
  }
  
  document.body.classList.add('page-transition');
  setTimeout(() => {
    document.body.classList.remove('page-transition');
  }, 300);
  
  NProgress.done();
});

export default router;
