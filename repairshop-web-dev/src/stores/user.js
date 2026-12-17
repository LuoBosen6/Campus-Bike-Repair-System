// @ts-check

import { defineStore } from 'pinia';
import { login as apiLogin, logout as apiLogout, getInfo as apiGetInfo } from '@/api/login';
import { getToken, setToken, removeToken } from '@/utils/auth';
import { normalizeAuthPayload } from '@/utils/permission';

/** @typedef {import('@/types/api').LoginRequest} LoginRequest */
/** @typedef {import('@/types/api').LoginResponse} LoginResponse */
/** @typedef {import('@/types/api').GetInfoResponse} GetInfoResponse */

/**
 * @typedef {object} UserState
 * @property {string} token
 * @property {string} name
 * @property {string} avatar
 * @property {string[]} roles
 * @property {string[]} permissions
 * @property {string} nickName
 * @property {string} loginDate
 * @property {string} loginIp
 */

export const useUserStore = defineStore('user', {
  /** @returns {UserState} */
  state: () => ({
    token: getToken() || '',
    name: '',
    avatar: '',
    roles: [],
    permissions: [],
    nickName: '',
    loginDate: '',
    loginIp: '',
  }),

  getters: {
    // 用户信息对象，用于向后兼容
    userInfo: (state) => ({
      userName: state.name,
      nickName: state.nickName,
      avatar: state.avatar,
      roles: state.roles,
      permissions: state.permissions,
      loginDate: state.loginDate,
      loginIp: state.loginIp
    })
  },

  actions: {
    // 登录
    /**
     * @param {LoginRequest} loginInfo
     * @returns {Promise<void>}
     */
    async login(loginInfo) {
      try {
        /** @type {LoginResponse} */
        const res = await apiLogin({
          username: loginInfo.username,
          password: loginInfo.password,
          code: loginInfo.code,
          uuid: loginInfo.uuid
        });
        const token = res.token || res.data?.token || res.data?.access_token;
        setToken(token);
        this.token = token;
      } catch (error) {
        throw error;
      }
    },

    // 获取用户信息
    /**
     * @returns {Promise<GetInfoResponse>}
     */
    async getInfo() {
      try {
        /** @type {GetInfoResponse} */
        const res = await apiGetInfo();
        const { roles, permissions } = normalizeAuthPayload(res);
        this.roles = roles;
        this.permissions = permissions;
        this.name = res.user?.userName || '';
        this.avatar = res.user?.avatar || '';
        this.nickName = res.user?.nickName || '';
        this.loginDate = res.user?.loginDate || '';
        this.loginIp = res.user?.loginIp || '';
        return res;
      } catch (error) {
        throw error;
      }
    },

    // 退出系统
    /**
     * @returns {Promise<void>}
     */
    async logout() {
      try {
        await apiLogout();
      } finally {
        // 无论 /logout 是否成功，都必须清掉本地会话，否则过期 token 会把用户困在当前页
        this.token = '';
        this.roles = [];
        this.permissions = [];
        removeToken();
      }
    },

    // 前端 登出
    fedLogout() {
      this.token = '';
      removeToken();
    },

  }
});
