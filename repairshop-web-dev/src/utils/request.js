// @ts-check

import axios from 'axios';
import { saveAs } from 'file-saver';
import { useUserStore } from '@/stores/user';
import { getToken, removeToken } from '@/utils/auth';
import errorCode from '@/utils/errorCode';
import { notification } from 'ant-design-vue';
import { blobValidate } from '@/utils/bearjia';
import BearJiaUtil from '@/utils/BearJiaUtil.js';
import { useLoadingStore } from '@/stores/loading';

axios.defaults.headers.common['Content-Type'] = 'application/json;charset=utf-8';
// 创建axios实例
/** @type {import('@/types/request').RequestInstance} */
const service = /** @type {any} */ (
  axios.create({
    // axios中请求配置有baseURL选项，表示请求URL公共部分
    baseURL: import.meta.env.VITE_APP_BASE_API,
    // 超时
    timeout: 10000,
  })
);
// 白名单接口，不需要token验证
const whiteList = [
    '/captchaImage',
    '/userLogin/login',
    '/userLogin/loginCode',
    '/userRegister/register',
    '/login',
    '/register',
];

// request拦截器
service.interceptors.request.use(
    (config) => {
        // 全局 loading 控制
        if (config.loading) {
            const loadingStore = useLoadingStore();
            loadingStore.show({ tip: typeof config.loading === 'string' ? config.loading : '加载中...' });
        }
        const headers = /** @type {any} */ (config.headers);
        const token = getToken();
        if (token) {
            headers['Authorization'] = 'Bearer ' + token;
        }
        // 判断是否为白名单接口
        const requestUrl = config.url || '';
        const isWhiteList = whiteList.some(url => requestUrl.includes(url));
        // 是否需要设置 token
        const isToken = headers?.isToken === false;
        if (!isWhiteList && !isToken && !token) {
            return Promise.reject('未登录或登录已过期');
        }
        // GET 仅传递基础类型查询参数，避免嵌套对象拼进 URL 导致 Tomcat 解析失败
        if (config.method === 'get' && config.params) {
            const cleanParams = {};
            Object.keys(config.params).forEach((key) => {
                const value = config.params[key];
                if (value === null || value === undefined || value === '') {
                    return;
                }
                if (typeof value === 'object') {
                    return;
                }
                cleanParams[key] = value;
            });
            config.params = cleanParams;
        }
        return config;
    },
    (error) => {
        console.error(error);
        return Promise.reject(error);
    }
);

// 响应拦截器
let sessionExpiredHandling = false;
function handleSessionExpired() {
    if (sessionExpiredHandling) {
        return;
    }
    sessionExpiredHandling = true;
    try {
        useUserStore().fedLogout();
    } catch (e) {
        removeToken();
    }
    notification.error({
        message: '系统提示',
        description: '登录状态已过期，请重新登录',
        duration: 3
    });
    const redirect = encodeURIComponent(location.pathname + location.search);
    location.href = `/login?redirect=${redirect}`;
}

service.interceptors.response.use(
    (res) => {
        // 关闭全局 loading
        if (res.config.loading) {
            useLoadingStore().hide();
        }
        // 未设置状态码则默认成功状态
        const code = res.data.code || 200;
        // 获取错误信息
        const msg = errorCode[code] || res.data.msg || errorCode['default'];

        if (code === 401) {
            // 会话过期：只做本地清理并跳转，不再请求 /logout（否则过期 token 再次触发 401 形成死循环）
            handleSessionExpired();
            return Promise.reject('无效的会话，或者会话已过期，请重新登录。');
        } else if (code === 500) {
            notification.error({
                message: '系统提示',
                description: msg,
                duration: 3
            });
            return Promise.reject(new Error(msg));
        } else if (code !== 200) {
            notification.error({
                message: '系统提示',
                description: msg,
                duration: 3
            });
            return Promise.reject('error');
        } else {
            return res.data;
        }
    },
    (error) => {
        // 关闭全局 loading
        if (error?.config?.loading) {
            useLoadingStore().hide();
        }
        console.error('err' + error);
        let message = error?.message || '';
        if (message == "Network Error") {
            message = "后端接口连接异常";
        } else if (message.includes("timeout")) {
            message = "系统接口请求超时";
        } else if (message.includes("Request failed with status code")) {
            message = "系统接口" + message.substr(message.length - 3) + "异常";
        }
        notification.error({
            message: '错误',
            description: message,
            duration: 3
        });
        return Promise.reject(error);
    }
);

// 通用下载方法
/**
 * @param {string} url
 * @param {Record<string, any>} params
 * @param {string} filename
 * @returns {Promise<void>}
 */
export function download(url, params, filename) {
    BearJiaUtil.messageInfo('开始下载数据，请稍候...');
    return service
        .get(url, {
            params,
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            responseType: 'blob',
        })
        .then(async (data) => {
            const isLogin = await blobValidate(data);
            if (isLogin) {
                const blob = new Blob([data]);
                saveAs(blob, filename);
            } else {
                const resText = await data.text();
                const rspObj = JSON.parse(resText);
                const errMsg = errorCode[rspObj.code] || rspObj.msg || errorCode['default'];
                notification.error({
                    message: '请求后端服务失败',
                    description: errMsg,
                    // duration: null,
                });
            }
        })
        .catch((r) => {
            console.error(r);
            notification.error({
                message: '请求后端服务失败',
                description: '下载文件出现错误，请联系管理员！',
                // duration: null,
            });
        });
}

export default service;
