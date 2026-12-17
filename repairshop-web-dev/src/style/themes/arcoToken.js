/**
 * Arco Design 风格 —— ant-design-vue v4 主题 Token
 *
 * 背景：本项目用 ant-design-vue v4（cssinjs），组件样式由 ConfigProvider 的
 * theme.token 决定，**不读 CSS 变量**。所以「做一套 Arco 风格」的正路是这里的
 * token，而不是 less 里的 --xxx 变量（那套只影响项目自己写 var() 的自定义元素）。
 *
 * 取值来源：Figma《Arco Design Pro 2.0 设计资源》节点 276-53790 的设计变量，
 * 缺失档位按 Arco 官方色板补全。
 * token 字段含义见 https://antdv.com/docs/vue/customize-theme-cn
 */

export const ARCO_FONT_FAMILY =
  "'PingFang SC', -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Microsoft YaHei', Roboto, 'Helvetica Neue', Arial, sans-serif";

export const arcoToken = {
  // === 品牌 / 语义色 ===
  colorPrimary: '#165DFF', // 主色/常规
  colorInfo: '#165DFF',
  colorSuccess: '#00B42A', // 成功
  colorWarning: '#FF7D00', // 警告（Arco 标准橙）
  colorError: '#F53F3F', // 危险 / 错误
  colorLink: '#165DFF',
  // === 文字（Arco 用实色，非透明黑）===
  colorText: '#1D2129', // 标题 / 主要文字
  colorTextSecondary: '#4E5969', // 正文
  colorTextTertiary: '#86909C', // 次要 / 占位
  colorTextQuaternary: '#C9CDD4', // 禁用

  // === 背景 ===
  colorBgLayout: '#F2F3F5', // 页面底
  colorBgContainer: '#FFFFFF', // 卡片 / 容器
  colorBgElevated: '#FFFFFF', // 弹层 / 下拉
  colorFillSecondary: '#F2F3F5', // 表头 / 次级填充
  colorFillTertiary: '#F7F8FA', // hover 浅填充
  colorFillQuaternary: '#F7F8FA',

  // === 边框 ===
  colorBorder: '#E5E6EB',
  colorBorderSecondary: '#F2F3F5',

  // === 形状 / 字体 / 尺寸（Arco 比 ant 更扁平、更舒展）===
  borderRadius: 4, // ant 默认 6，Arco 偏扁平
  fontSize: 14,
  lineHeight: 1.5715,
  fontFamily: ARCO_FONT_FAMILY,
  controlHeight: 36, // Arco 控件更高、更舒展（ant 默认 32）
  wireframe: false,

  // === 阴影（Arco 弹层阴影更轻、更柔）===
  boxShadow:
    '0 4px 10px rgba(29, 33, 41, 0.1), 0 0 1px rgba(29, 33, 41, 0.3)',
  boxShadowSecondary:
    '0 4px 10px rgba(29, 33, 41, 0.1), 0 0 1px rgba(29, 33, 41, 0.3)',
};

/**
 * 组件级微调（可选）。ant 默认 token 推不出来的、Arco 特有的细节放这里。
 */
export const arcoComponents = {
  Table: {
    headerBg: '#F2F3F5',
    headerColor: '#1D2129',
    rowHoverBg: '#F7F8FA',
  },
  Menu: {
    itemSelectedBg: '#E8F3FF',
    itemSelectedColor: '#165DFF',
  },
  Button: {
    primaryShadow: 'none',
  },
};

export default arcoToken;
