<template>
  <!-- 顶层 ConfigProvider 注入主题 token：全站 antd 组件都吃这套风格 -->
  <a-config-provider :theme="antThemeConfig">
    <!-- 通过src\router\index.vue.ts中的路由定义，展示对应的页面 -->
    <router-view/>
    <!-- 全局 loading 遮罩，由 request.js 中 loading 配置自动控制 -->
    <GlobalLoading />
  </a-config-provider>
</template>

<script setup>
import { computed } from 'vue';
import { theme as antdTheme } from 'ant-design-vue';
import themeManager from '@/utils/theme/themeManager';
import { arcoToken, arcoComponents } from '@/style/themes/arcoToken';

// 跟随 themeManager 的 skin / mode 响应式切换 antd 主题 token
const antThemeConfig = computed(() => {
  const { skin, mode } = themeManager.config.value;
  const isArco = skin === 'arco';
  return {
    token: isArco ? arcoToken : {},
    components: isArco ? arcoComponents : {},
    algorithm: mode === 'dark' ? antdTheme.darkAlgorithm : antdTheme.defaultAlgorithm,
  };
});
</script>
