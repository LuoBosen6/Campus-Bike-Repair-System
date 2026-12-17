<template>
  <a-layout-sider
      :theme="layoutSettings.darkMode ? 'dark' : 'light'"
      :collapsed="collapsed"
      :trigger="null"
      collapsible
      :class="{ 'dark-theme': layoutSettings.darkMode, 'colorful-icon': layoutSettings.sidebarColorfulIcon }"
      @collapse="$emit('update:collapsed', $event)"
  >
    <!-- Logo区域 -->
    <div class="layout-logo">
      <img v-if="!collapsed" :src="SYSTEM_INFO.logo" class="logo-img" :alt="`${SYSTEM_INFO.name} Logo`" />
      <img v-if="collapsed" :src="SYSTEM_INFO.logoNoFont" class="logo-img" :alt="`${SYSTEM_INFO.name} Logo`" />
      <!-- <span class="logo-title" v-show="!collapsed">{{ SYSTEM_INFO.name }}</span> -->
    </div>

    <!-- 菜单区域 -->
    <a-menu
        v-model:selectedKeys="selectedKeys"
        v-model:openKeys="openKeys"
        :theme="layoutSettings.darkMode ? 'dark' : 'light'"
        mode="inline"
        class="side-menu"
        @openChange="handleOpenChange"
    >
      <!-- 动态菜单（过滤 hidden，静态工作台永不展示） -->
      <template v-for="(router, index) in visibleMenuData">
        <!-- 情况1: 当父菜单有多个子菜单，或者设置了 alwaysShow 且有子菜单时，渲染成可折叠的 SubMenu -->
        <a-sub-menu
            v-if="router.children && (router.children.length > 1 || (router.alwaysShow && router.children.length === 1))"
            :key="`${router.path}-${index}`"
        >
          <template #icon>
            <BearJiaIcon :icon="router.meta?.icon || 'MenuOutlined'" />
          </template>
          <template #title>
            <span>{{ router.meta?.title }}</span>
            <!-- 新增: 判断父菜单本身是否是外链 -->
            <BearJiaIcon v-if="isExternal(router.path)" icon="LinkOutlined" class="external-link-icon" />
          </template>

          <!-- 内部子菜单渲染逻辑 -->
          <template v-for="(children, childIndex) in router.children">
            <!-- 二级父菜单 -->
            <a-sub-menu
                v-if="children.children && children.children.length > 0"
                :key="`${children.path}-${childIndex}`"
            >
              <template #icon>
                <BearJiaIcon :icon="children.meta?.icon || 'AppstoreOutlined'" />
              </template>
              <template #title>
                <span>{{ children.meta?.title }}</span>
                <!-- 新增: 判断二级父菜单是否是外链 -->
                <BearJiaIcon v-if="isExternal(children.path)" icon="LinkOutlined" class="external-link-icon" />
              </template>
              <!-- 三级菜单 -->
              <a-menu-item
                  v-for="(threeLevelChildren, threeIndex) in children.children"
                  :key="`${threeLevelChildren?.path}-${threeIndex}`"
                  @click="handleThreeLevelMenuClick(router.path, children, threeLevelChildren)"
              >
                <template #icon>
                  <BearJiaIcon :icon="threeLevelChildren.meta?.icon || 'BarsOutlined'" />
                </template>
                <span>{{ threeLevelChildren.meta?.title }}</span>
                <!-- 新增: 判断三级菜单是否是外链 -->
                <BearJiaIcon v-if="isExternal(threeLevelChildren.path)" icon="LinkOutlined" class="external-link-icon" />
              </a-menu-item>
            </a-sub-menu>
            <!-- 二级菜单 -->
            <a-menu-item
                v-else
                :key="`single-${children.path}-${childIndex}`"
                @click="handleMenuClick(router.name, router.path, router.meta.title, children.name, children.path, children.meta.title, children.component)"
            >
              <template #icon>
                <BearJiaIcon :icon="children.meta?.icon || 'BarsOutlined'" />
              </template>
              <span>{{ children.meta?.title }}</span>
              <!-- 新增: 判断二级菜单是否是外链 -->
              <BearJiaIcon v-if="isExternal(children.path)" icon="LinkOutlined" class="external-link-icon" />
            </a-menu-item>
          </template>
        </a-sub-menu>

        <!-- 情况2: 当父菜单只有一个子菜单且没有设置 alwaysShow 时 (包括外链)，直接渲染成一个普通的 MenuItem -->
        <a-menu-item
            v-else-if="router.children && router.children.length === 1 && !router.alwaysShow"
            :key="`single-child-wrapper-${router.path}-${router.children[0].path || 'index'}`"
            @click="handleMenuClick(router.name, router.path, router.meta?.title || router.children[0].meta?.title, router.children[0].name, router.children[0].path ?? '', router.children[0].meta?.title, router.children[0].component)"
        >
          <template #icon>
            <BearJiaIcon :icon="router.children[0].meta?.icon || router.meta?.icon || 'MenuOutlined'" />
          </template>
          <span>{{ router.children[0].meta?.title || router.meta?.title }}</span>
          <!-- 新增: 判断唯一的子菜单是否是外链 -->
          <BearJiaIcon v-if="isExternal(router.children[0].path)" icon="LinkOutlined" class="external-link-icon" />
        </a-menu-item>

        <!-- 情况3 (可选，容错): 没有子菜单的顶级菜单 -->
        <a-menu-item
            v-else-if="!router.children || router.children.length === 0"
            :key="`no-child-${router.path}-${index}`"
            @click="handleMenuClick(null, null, null, router.name, router.path, router.meta.title, router.component)"
        >
          <template #icon>
            <BearJiaIcon :icon="router.meta?.icon || 'MenuOutlined'" />
          </template>
          <span>{{ router.meta?.title }}</span>
          <!-- 新增: 判断顶级菜单本身是否是外链 -->
          <BearJiaIcon v-if="isExternal(router.path)" icon="LinkOutlined" class="external-link-icon" />
        </a-menu-item>
      </template>
    </a-menu>
  </a-layout-sider>
</template>

<script setup>
import { ref, computed } from 'vue';
import { BearJiaIcon } from '@/utils/BearJiaIcon.js';
import { isExternal } from '@/utils/bearjia.js';
import { SYSTEM_INFO } from '@/config/system.config';
import logoUrl from '@/assets/images/logo.png';
import { filterVisibleMenus } from '@/stores/permission';

const props = defineProps({
  collapsed: Boolean,
  menuData: Array,
  layoutSettings: Object
});

const emit = defineEmits(['update:collapsed', 'menuSelect']);

const selectedKeys = ref([]);
const openKeys = ref([]);

// 静态 hidden 路由（如写死工作台）不参与展示
const visibleMenuData = computed(() => filterVisibleMenus(props.menuData || []));

const handleOpenChange = (keys) => {
  if (keys.length <= 1) {
    openKeys.value = keys;
    return;
  }

  const latestKey = keys[keys.length - 1];
  const isTopLevel = visibleMenuData.value.some((item, idx) => `${item.path}-${idx}` === latestKey);

  if (isTopLevel) {
    openKeys.value = [latestKey];
  } else {
    openKeys.value = keys;
  }
};

const handleMenuClick = (fatherName, fatherPath, fatherTitle, name, path, title, component) => {
  try {
    // 检查是否是外链
    if (isExternal(path)) {
      window.open(path, '_blank');
      return;
    }

    const fatherIndex = visibleMenuData.value.findIndex(item => item.path === fatherPath);
    const childIndex = visibleMenuData.value[fatherIndex]?.children?.findIndex(item => item.path === path);
    if (fatherIndex > -1 && childIndex > -1) {
      selectedKeys.value = [`${path}-${childIndex}`];
      openKeys.value = [`${fatherPath}-${fatherIndex}`];
    } else {
      // 顶级菜单或首页等无父子结构的项
      const topIndex = visibleMenuData.value.findIndex(item => item.path === path || item.path === fatherPath);
      selectedKeys.value = topIndex > -1
        ? [`single-child-wrapper-${visibleMenuData.value[topIndex].children?.[0]?.path || path}`]
        : [path];
      openKeys.value = [];
    }
    emit('menuSelect', {
      fatherName, fatherPath, fatherTitle, name, path, title, component
    });
  } catch (error) {
    console.error('菜单点击错误:', error);
  }
};

const handleThreeLevelMenuClick = (greatFatherPath, father, menu) => {
  try {
    // 检查是否是外链
    if (isExternal(menu.path)) {
      // 外链直接在新窗口打开，不触发路由跳转
      window.open(menu.path, '_blank');
      return;
    }

    const greatFatherIndex = visibleMenuData.value.findIndex(item => item.path === greatFatherPath);
    const fatherIndex = visibleMenuData.value[greatFatherIndex]?.children.findIndex(item => item.path === father.path);
    const menuIndex = father?.children.findIndex(item => item.path === menu.path);

    selectedKeys.value = [`${menu.path}-${menuIndex}`];
    openKeys.value = [
      `${greatFatherPath}-${greatFatherIndex}`,
      `${father.path}-${fatherIndex}`
    ];

    emit('menuSelect', {
      greatFatherPath, father, menu
    });
  } catch (error) {
    console.error('三级菜单点击错误:', error);
  }
};

const setCurrentMenu = (fullPath) => {
  console.log('SideMenu.setCurrentMenu 被调用，路径:', fullPath);

  if (!visibleMenuData.value || visibleMenuData.value.length === 0) {
    console.log('菜单数据为空');
    return;
  }

  // 遍历菜单数据查找匹配的路径
  for (const [routerIndex, router] of visibleMenuData.value.entries()) {
    if (!router.children) continue;

    for (const [childIndex, child] of router.children.entries()) {
      // 构建完整路径进行比较
      const childFullPath = `${router.path}/${child.path}`;

      // 检查三级菜单
      if (child.children && child.children.length > 0) {
        for (const [threeIndex, threeLevel] of child.children.entries()) {
          const threeFullPath = `${router.path}/${threeLevel.path}`;

          // 同时匹配完整路径和相对路径
          if (threeLevel.path === fullPath || threeFullPath === fullPath) {
            selectedKeys.value = [`${threeLevel.path}-${threeIndex}`];
            openKeys.value = [
              `${router.path}-${routerIndex}`,
              `${child.path}-${childIndex}`
            ];
            console.log('找到三级菜单:', {
              匹配路径: threeLevel.path,
              完整路径: threeFullPath,
              selectedKeys: selectedKeys.value,
              openKeys: openKeys.value
            });
            return;
          }
        }
      } else {
        // 检查二级菜单 - 同时匹配完整路径和相对路径
        if (child.path === fullPath || childFullPath === fullPath) {
          selectedKeys.value = [`single-${child.path}-${childIndex}`];
          openKeys.value = [`${router.path}-${routerIndex}`];
          console.log('找到二级菜单:', {
            子菜单路径: child.path,
            完整路径: childFullPath,
            selectedKeys: selectedKeys.value,
            openKeys: openKeys.value
          });
          return;
        }
      }
    }

    // 检查只有一个子菜单的情况
    if (router.children.length === 1) {
      const onlyChild = router.children[0];
      const onlyChildFullPath = `${router.path}/${onlyChild.path}`;

      if (onlyChild.path === fullPath || onlyChildFullPath === fullPath) {
        selectedKeys.value = [`single-child-wrapper-${onlyChild.path}`];
        openKeys.value = [];
        console.log('找到单子菜单:', {
          子菜单路径: onlyChild.path,
          完整路径: onlyChildFullPath,
          selectedKeys: selectedKeys.value
        });
        return;
      }
    }
  }

  console.log('未找到匹配的菜单项，路径:', fullPath);
  console.log('菜单数据示例:', visibleMenuData.value.slice(0, 2).map(r => ({
    path: r.path,
    children: r.children?.slice(0, 2).map(c => ({
      path: c.path,
      hasChildren: !!c.children
    }))
  })));
};

defineExpose({ setCurrentMenu });
</script>

<style lang="less">
@import '@/style/components/menu.less';
.ant-layout-sider{
  width: 68px!important;
}
:deep(.ant-layout-sider) {
  margin: 16px 0 16px 16px;
  border-radius: 16px;
  overflow: hidden;
  background: var(--component-background) !important;
  width: 68px!important;

  /* ========== 暗黑模式 - 高级现代化设计 ========== */
  &.dark-theme {
    /* 步骤1: 使用 Level 2 背景（侧边栏专用） */
    background: var(--sidebar-background) !important;

    /* 步骤2: 细边框增强质感 */
    border: 1px solid var(--border-color);
    box-shadow: 2px 0 12px rgba(0, 0, 0, 0.4);

    .layout-logo {
      background-color: var(--sidebar-background) !important;
      /* 步骤2: 底部细边框分隔 */
      border-bottom: 1px solid var(--border-color);
      padding: 20px 16px;
    }

    // 强制覆盖 Ant Design 的默认暗色菜单背景
    .ant-menu {
      background: var(--sidebar-background) !important;

      &.ant-menu-dark {
        background: var(--sidebar-background) !important;
      }
    }
  }

  &:not(.dark-theme) {
    .layout-logo {
      background-color: var(--component-background);
    }
  }
}

.layout-logo {
  display: flex;
  align-items: center;
  padding: 16px;
  background-color: var(--component-background);
  transition: all 0.3s ease;

  .logo-img {
    width: 100%;
    height: auto;
    // height: 32px;
    // margin-right: 8px;
    transition: transform 0.3s ease;

    &:hover {
      transform: scale(1.05);
    }
  }

  .logo-title {
    /* 步骤3: 一级文字 */
    color: var(--text-primary);
    font-size: 18px;
    font-weight: 600;
    white-space: nowrap;
    opacity: 1;
    transition: all 0.3s;
  }
}

.side-menu {
  height: calc(100% - 64px);
  overflow-y: auto;
  scrollbar-width: none;
  -ms-overflow-style: none;

  /* 优化滚动条样式（Webkit） */
  &::-webkit-scrollbar {
    width: 4px;
  }

  &::-webkit-scrollbar-track {
    background: transparent;
  }

  &::-webkit-scrollbar-thumb {
    background: var(--border-color);
    border-radius: 2px;

    &:hover {
      background: var(--border-hover);
    }
  }
}
// 在您的 style 标签内，可以放在 .side-menu 样式定义的旁边
.external-link-icon {
  margin-left: 56px;
  color: var(--text-tertiary);
  vertical-align: middle;
  transition: color 0.3s ease;
}

/* ========== 暗黑模式菜单项优化 - 精致线条设计 ========== */
.ant-layout-sider.dark-theme {
  .external-link-icon {
    color: var(--text-tertiary);
  }

  /* 菜单项基础样式 */
  :deep(.ant-menu-item),
  :deep(.ant-menu-submenu-title) {
    transition: all 0.2s ease;
    border-radius: 0 8px 8px 0;
    margin: 2px 8px 2px 0;
    padding-left: 20px !important;
    position: relative;
    border: none;
    background: transparent !important;

    /* 左侧线条预留位置 */
    &::before {
      content: '';
      position: absolute;
      left: 0;
      top: 50%;
      transform: translateY(-50%);
      width: 3px;
      height: 0;
      background: var(--primary-color);
      border-radius: 0 2px 2px 0;
      transition: height 0.2s ease;
    }

    &:hover {
      background: var(--hover-bg) !important;
      color: var(--primary-color) !important;

      .anticon {
        color: var(--primary-color) !important;
      }

      /* 悬停时显示短线条 */
      &::before {
        height: 50%;
      }
    }
  }

  /* 激活菜单项 - 精致线条设计 */
  :deep(.ant-menu-item-selected) {
    /* 使用半透明蓝色背景 */
    background: var(--menu-item-active-bg) !important;
    /* 移除边框和阴影 */
    border: none !important;
    box-shadow: none !important;
    /* 文字使用主题色 */
    color: var(--primary-color) !important;

    /* 左侧 3px 亮蓝色线条 */
    &::before {
      height: 60%;
      background: var(--menu-active-border);
    }

    .anticon {
      color: var(--primary-color) !important;
    }

    /* 悬停时保持样式 */
    &:hover {
      background: rgba(96, 165, 250, 0.15) !important;

      &::before {
        height: 70%;
      }
    }
  }

  /* 子菜单展开状态 */
  :deep(.ant-menu-submenu-selected) {
    > .ant-menu-submenu-title {
      color: var(--primary-color) !important;

      .anticon {
        color: var(--primary-color) !important;
      }
    }
  }

  /* 子菜单内的菜单项 */
  :deep(.ant-menu-sub) {
    background: transparent !important;

    .ant-menu-item {
      padding-left: 48px !important;
    }
  }
}

/* ========== 彩色图标样式 ========== */
.ant-layout-sider.colorful-icon,
.colorful-icon {
  // 菜单项图标样式 - 基础样式
  .side-menu .ant-menu-item .anticon,
  .side-menu .ant-menu-submenu-title .anticon {
    position: relative;
    width: 32px !important;
    height: 32px !important;
    display: inline-flex !important;
    align-items: center !important;
    justify-content: center !important;
    border-radius: 8px !important;
    margin-right: 8px !important;
    transition: all 0.3s ease !important;
    font-size: 16px !important;
  }

  // 为不同菜单项设置不同的图标背景色
  .side-menu .ant-menu-item:nth-child(8n+1) .anticon,
  .side-menu .ant-menu-submenu:nth-child(8n+1) > .ant-menu-submenu-title .anticon {
    background: rgba(24, 144, 255, 0.15) !important;
    color: #1890ff !important;
  }

  .side-menu .ant-menu-item:nth-child(8n+2) .anticon,
  .side-menu .ant-menu-submenu:nth-child(8n+2) > .ant-menu-submenu-title .anticon {
    background: rgba(82, 196, 26, 0.15) !important;
    color: #52c41a !important;
  }

  .side-menu .ant-menu-item:nth-child(8n+3) .anticon,
  .side-menu .ant-menu-submenu:nth-child(8n+3) > .ant-menu-submenu-title .anticon {
    background: rgba(250, 173, 20, 0.15) !important;
    color: #faad14 !important;
  }

  .side-menu .ant-menu-item:nth-child(8n+4) .anticon,
  .side-menu .ant-menu-submenu:nth-child(8n+4) > .ant-menu-submenu-title .anticon {
    background: rgba(245, 34, 45, 0.15) !important;
    color: #f5222d !important;
  }

  .side-menu .ant-menu-item:nth-child(8n+5) .anticon,
  .side-menu .ant-menu-submenu:nth-child(8n+5) > .ant-menu-submenu-title .anticon {
    background: rgba(114, 46, 209, 0.15) !important;
    color: #722ed1 !important;
  }

  .side-menu .ant-menu-item:nth-child(8n+6) .anticon,
  .side-menu .ant-menu-submenu:nth-child(8n+6) > .ant-menu-submenu-title .anticon {
    background: rgba(19, 194, 194, 0.15) !important;
    color: #13c2c2 !important;
  }

  .side-menu .ant-menu-item:nth-child(8n+7) .anticon,
  .side-menu .ant-menu-submenu:nth-child(8n+7) > .ant-menu-submenu-title .anticon {
    background: rgba(235, 47, 150, 0.15) !important;
    color: #eb2f96 !important;
  }

  .side-menu .ant-menu-item:nth-child(8n) .anticon,
  .side-menu .ant-menu-submenu:nth-child(8n) > .ant-menu-submenu-title .anticon {
    background: rgba(250, 140, 22, 0.15) !important;
    color: #fa8c16 !important;
  }

  // 子菜单内的图标也应用彩色样式
  .side-menu .ant-menu-sub {
    .ant-menu-item:nth-child(8n+1) .anticon {
      background: rgba(24, 144, 255, 0.15) !important;
      color: #1890ff !important;
    }
    .ant-menu-item:nth-child(8n+2) .anticon {
      background: rgba(82, 196, 26, 0.15) !important;
      color: #52c41a !important;
    }
    .ant-menu-item:nth-child(8n+3) .anticon {
      background: rgba(250, 173, 20, 0.15) !important;
      color: #faad14 !important;
    }
    .ant-menu-item:nth-child(8n+4) .anticon {
      background: rgba(245, 34, 45, 0.15) !important;
      color: #f5222d !important;
    }
    .ant-menu-item:nth-child(8n+5) .anticon {
      background: rgba(114, 46, 209, 0.15) !important;
      color: #722ed1 !important;
    }
    .ant-menu-item:nth-child(8n+6) .anticon {
      background: rgba(19, 194, 194, 0.15) !important;
      color: #13c2c2 !important;
    }
    .ant-menu-item:nth-child(8n+7) .anticon {
      background: rgba(235, 47, 150, 0.15) !important;
      color: #eb2f96 !important;
    }
    .ant-menu-item:nth-child(8n) .anticon {
      background: rgba(250, 140, 22, 0.15) !important;
      color: #fa8c16 !important;
    }
  }

  // 悬停时增强背景色
  .side-menu .ant-menu-item:hover .anticon,
  .side-menu .ant-menu-submenu-title:hover .anticon {
    transform: scale(1.05) !important;
  }

  // 选中状态保持图标颜色
  .side-menu .ant-menu-item-selected .anticon {
    transform: scale(1.05) !important;
  }
}
</style>
