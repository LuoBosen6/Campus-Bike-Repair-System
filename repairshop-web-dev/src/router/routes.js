// 使用路由懒加载
import frontendRoutes from './frontend';
import { ROUTER_CONFIG, resolveHomeRouteParts } from '@/config/system.config';

const { parentPath: homeParentPath, childPath: homeChildPath, fullPath: homeFullPath } = resolveHomeRouteParts();

const homeLayoutRoute = {
  path: homeParentPath,
  component: () => import(/* webpackChunkName: "layout" */ '@/layout/BaseLayout.vue'),
  redirect: homeFullPath,
  // 静态首页仅用于路由落地，不参与侧栏/顶栏菜单展示（菜单由后端返回）
  hidden: true,
  children: [
    {
      name: ROUTER_CONFIG.homeRouteName,
      path: homeChildPath,
      component: () => import(/* webpackChunkName: "workbench" */ '@/views/workbench/WorkbenchPage.vue'),
      hidden: true,
      meta: {
        title: ROUTER_CONFIG.homeTitle,
        icon: 'dashboard',
        affix: true,
        hidden: true
      }
    }
  ],
};

// 公共路由
export const constantRoutes = [
  {
    path: '/login',
    name: 'LoginPage',
    component: () => import(/* webpackChunkName: "login" */ '@/views/LoginPage.vue'),
    hidden: true
  },
  {
    path: '/login2',
    name: 'LoginPage2',
    component: () => import(/* webpackChunkName: "login" */ '@/views/LoginPage2.vue'),
    hidden: true
  },
  {
    path: '/login3',
    name: 'LoginPage3',
    component: () => import(/* webpackChunkName: "login" */ '@/views/LoginPage3.vue'),
    hidden: true
  },
  {
    path: '/register',
    name: 'RegisterPage',
    component: () => import(/* webpackChunkName: "login" */ '@/views/RegisterPage.vue'),
    hidden: true
  },
  {
    path: '/404',
    component: () => import(/* webpackChunkName: "error" */ '@/views/404.vue'),
    hidden: true
  },
//   {
//     path: '/401',
//     component: () => import(/* webpackChunkName: "error" */ '@/views/error/401.vue'),
//     hidden: true
//   },
  // 根路径重定向到配置的首页（父路径已是 / 时由 homeLayoutRoute 自身 redirect）
  ...(homeParentPath !== '/' ? [{ path: '/', redirect: homeFullPath }] : []),
  homeLayoutRoute,
  {
    path: '/system/user/profile',
    name: 'profile',
    component: () => import(/* webpackChunkName: "layout" */ '@/layout/BaseLayout.vue'),
    redirect: '/system/user/profile',
    meta: {
      title: '个人信息',
      icon: 'user'
    },
    children: [
      {
        path: '',
        name: 'UserProfile',
        component: () => import(/* webpackChunkName: "profile" */ '@/views/system/user/profile/index.vue'),
        meta: {
          title: '个人信息',
          icon: 'user'
        }
      }
    ],
  },
    {
        path: '/system/role/module',
        component: () => import(/* webpackChunkName: "layout" */ '@/layout/BaseLayout.vue'),
        redirect: '/system/role/module/authUser',
        children: [
            {
                name: 'RoleAuthUser',
                path: 'authUser',
                component: () => import(/* webpackChunkName: "role" */ '@/views/system/role/module/authUser.vue'),
                meta: {
                    title: '角色授权用户',
                    icon: 'user'
                }
            }
        ],
    },
  // 前台路由
  ...frontendRoutes
];

export default constantRoutes;
