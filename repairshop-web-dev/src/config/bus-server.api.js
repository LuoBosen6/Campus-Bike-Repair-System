/**
 * bus-server 接口路径（与 bus-admin 后端对齐）
 * 管理端接口路径前缀 /system、/userLogin、/monitor
 */
export const BUS_SERVER_API = {
  /** 验证码 */
  captchaImage: '/captchaImage',
  /** 管理端登录 */
  login: '/userLogin/login',
  /** 用户信息 */
  getInfo: '/userLogin/getInfo',
  /** 动态路由 */
  getRouters: '/userLogin/getRouters',
  /** 退出 */
  logout: '/logout',
  /** 注册 */
  register: '/userRegister/register',
};
