// 仅供参考/初始化 SQL 对照，运行时侧边栏仅走后端 getRouters（按角色权限）
const LAYOUT = 'Layout';

function dir(name, path, title, icon, children) {
  return {
    name,
    path,
    component: LAYOUT,
    redirect: 'noRedirect',
    alwaysShow: true,
    meta: { title, icon },
    children,
  };
}

function page(name, path, component, title, icon = 'documentation') {
  return { name, path, component, meta: { title, icon } };
}

export const adminAsyncMenus = [
  dir('System', '/system', '系统管理', 'system', [
    page('User', 'user', 'system/user/index', '用户管理', 'user'),
    page('Role', 'role', 'system/role/index', '角色管理', 'peoples'),
    page('Menu', 'menu', 'system/menu/index', '菜单管理', 'tree-table'),
    page('Dept', 'dept', 'system/dept/index', '部门管理', 'tree'),
    page('Post', 'post', 'system/post/index', '岗位管理', 'post'),
    page('Dict', 'dict', 'system/dict/index', '字典管理', 'dict'),
    page('Config', 'config', 'system/config/index', '参数设置', 'edit'),
    page('Notice', 'notice', 'system/notice/index', '通知公告', 'message'),
  ]),
  dir('Monitor', '/monitor', '系统监控', 'monitor', [
    page('Online', 'online', 'monitor/online/index', '在线用户', 'online'),
    page('Server', 'server', 'monitor/server/index', '服务监控', 'server'),
    page('Cache', 'cache', 'monitor/cache/index', '缓存监控', 'redis'),
    page('Logininfor', 'logininfor', 'monitor/logininfor/index', '登录日志', 'logininfor'),
    page('MonOperlog', 'operlog', 'monitor/operlog/index', '操作日志', 'form'),
  ]),
  dir('Tool', '/tool', '系统工具', 'tool', [
    page('Gen', 'gen', 'tool/gen/index', '代码生成', 'code'),
  ]),
  dir('Resource', '/resourceMangement', '资源管理', 'component', [
    page('DriverMgt', 'dirverMangement', 'resourceMangement/dirverMangement/index', '司机管理', 'user'),
  ]),
  // 修车铺业务：平铺为顶级菜单（无 repair_shop 父级目录），组件仍落在 views/repair_shop/*
  page('RepairWorkbench', 'repairWorkbench', 'repair_shop/workbench/index', '工作台', 'dashboard'),
  page('RepairUser', 'repairUser', 'repair_shop/user/index', '用户管理', 'team'),
  page('RepairRepairer', 'repairer', 'repair_shop/repairer/index', '维修人员管理', 'tool'),
  page('RepairStation', 'station', 'repair_shop/station/index', '维修点管理', 'environment'),
  page('RepairOrder', 'repairOrder', 'repair_shop/order/index', '工单管理', 'file-text'),
  page('RepairPrice', 'repairPrice', 'repair_shop/price/index', '价格与配件管理', 'dollar'),
  page('RepairRevenue', 'repairRevenue', 'repair_shop/revenue/index', '收益明细', 'money-collect'),
  page('RepairNotice', 'repairNotice', 'repair_shop/notice/index', '公告管理', 'notification'),
  page('RepairFeedback', 'repairFeedback', 'repair_shop/feedback/index', '评价与反馈', 'star'),
];
