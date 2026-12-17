/**
 * Vite 性能优化配置
 * 用于减少开发环境请求数量和提升加载速度
 */

/**
 * 获取依赖预构建配置
 * 将常用的依赖提前打包，减少请求数量
 */
export function getOptimizeDeps() {
  return {
    // 明确需要预构建的依赖
    include: [
      // Vue 核心生态
      'vue',
      'vue-router',
      'pinia',
      '@vueuse/core',

      // Ant Design Vue 核心
      'ant-design-vue',
      'ant-design-vue/es',
      '@ant-design/icons-vue',

      // 常用 Ant Design 组件
      'ant-design-vue/es/button',
      'ant-design-vue/es/input',
      'ant-design-vue/es/form',
      'ant-design-vue/es/table',
      'ant-design-vue/es/modal',
      'ant-design-vue/es/message',
      'ant-design-vue/es/notification',
      'ant-design-vue/es/select',
      'ant-design-vue/es/menu',
      'ant-design-vue/es/layout',
      'ant-design-vue/es/card',
      'ant-design-vue/es/pagination',
      'ant-design-vue/es/drawer',
      'ant-design-vue/es/dropdown',
      'ant-design-vue/es/tabs',
      'ant-design-vue/es/tree',
      'ant-design-vue/es/upload',
      'ant-design-vue/es/date-picker',
      'ant-design-vue/es/spin',
      'ant-design-vue/es/tooltip',
      'ant-design-vue/es/popover',
      'ant-design-vue/es/checkbox',
      'ant-design-vue/es/radio',
      'ant-design-vue/es/switch',
      'ant-design-vue/es/breadcrumb',
      'ant-design-vue/es/steps',
      'ant-design-vue/es/tag',
      'ant-design-vue/es/badge',
      'ant-design-vue/es/divider',
      'ant-design-vue/es/avatar',
      'ant-design-vue/es/space',
      'ant-design-vue/es/descriptions',
      'ant-design-vue/es/empty',
      'ant-design-vue/es/result',
      'ant-design-vue/es/skeleton',
      'ant-design-vue/es/alert',
      'ant-design-vue/es/progress',
      'ant-design-vue/es/popconfirm',
      'ant-design-vue/es/cascader',
      'ant-design-vue/es/tree-select',
      'ant-design-vue/es/transfer',
      'ant-design-vue/es/auto-complete',
      'ant-design-vue/es/input-number',
      'ant-design-vue/es/slider',
      'ant-design-vue/es/time-picker',
      'ant-design-vue/es/timeline',
      'ant-design-vue/es/collapse',

      // 编辑器
      '@wangeditor/editor',
      '@wangeditor/editor-for-vue',

      // 表单设计器
      '@form-create/ant-design-vue',
      '@form-create/antd-designer',

      // 代码高亮
      'vue3-highlightjs',
      'highlight.js',

      // 工具库
      'axios',
      'dayjs',
      'js-cookie',
      'nprogress',
      'sortablejs',
      'file-saver',
      'echarts',
      'particles.js',
      'vue-request',
      'vue-cropper',
    ],

    // 排除不需要预构建的依赖
    exclude: [
      // 已经是 ESM 格式的模块
    ],

    // 强制重新预构建（解决缓存问题）
    force: false,

    // esbuild 配置
    esbuildOptions: {
      target: 'es2015',
    },
  };
}

/**
 * 获取服务器配置优化
 */
export function getServerOptimization() {
  return {
    // 预热常用文件，减少首次访问延迟
    warmup: {
      clientFiles: [
        './src/main.js',
        './src/App.vue',
        './src/router/index.js',
        './src/stores/**/*.js',
        './src/components/layout/**/*.vue',
        './src/components/common/**/*.vue',
      ],
    },

    // 文件系统缓存
    fs: {
      // 允许访问的目录
      allow: ['.'],
      // 严格模式
      strict: true,
    },
  };
}

/**
 * 获取 CSS 优化配置
 */
export function getCSSOptimization() {
  return {
    preprocessorOptions: {
      less: {
        javascriptEnabled: true,
        modifyVars: {
          // 这里可以覆盖 Ant Design 的 Less 变量
        },
        // 优化 less 编译
        math: 'parens-division',
      },
    },
    // 开发环境也启用 CSS 代码分割
    devSourcemap: false,
  };
}

/**
 * 获取构建性能优化配置
 */
export function getPerformanceOptimization(isProd) {
  return {
    // 禁用 bfcache 优化
    bfcache: false,

    // chunk 大小警告限制
    chunkSizeWarningLimit: 1500,

    // 生产环境移除 console
    minify: isProd ? 'terser' : false,

    // 关闭生产环境 sourcemap
    sourcemap: isProd ? false : false,

    // 输出目录清理
    emptyOutDir: true,
  };
}
