<template>
  <div class="mix-top-menu">
    <a-menu
      mode="horizontal"
      :selectedKeys="selectedKeys"
      @select="handleMenuSelect"
      class="mix-top-menu-container"
    >
      <!-- 一级菜单 - 只显示一级，不显示下拉 -->
      <a-menu-item
        v-for="(router, index) in visibleMenuData"
        :key="`${router.path}-${index}`"
        @click="handleFirstLevelMenuClick(router)"
      >
        <template #icon>
          <BearJiaIcon :icon="router.meta?.icon || 'MenuOutlined'" />
        </template>
        {{ router.meta?.title }}
      </a-menu-item>
    </a-menu>
  </div>
</template>

<script setup>
import { ref, watch, computed } from 'vue';
import { BearJiaIcon } from '@/utils/BearJiaIcon.js';
import { filterVisibleMenus } from '@/stores/permission';

const props = defineProps({
  menuData: {
    type: Array,
    default: () => []
  },
  currentFirstLevelMenu: {
    type: Object,
    default: null
  }
});

const emit = defineEmits(['firstLevelMenuSelect', 'menuSelect']);

// 菜单状态
const selectedKeys = ref([]);
const visibleMenuData = computed(() => filterVisibleMenus(props.menuData || []));

// 监听当前一级菜单变化
watch(() => props.currentFirstLevelMenu, (newValue) => {
  if (newValue) {
    const menuIndex = visibleMenuData.value.findIndex(item => item.path === newValue.path);
    if (menuIndex !== -1) {
      selectedKeys.value = [`${newValue.path}-${menuIndex}`];
    }
  } else {
    selectedKeys.value = [];
  }
}, { immediate: true });

// 设置当前激活菜单（用于页面刷新后恢复状态）
const setCurrentMenu = (fullPath) => {
  console.log('MixTopMenu.setCurrentMenu 被调用，路径:', fullPath);

  if (!visibleMenuData.value || visibleMenuData.value.length === 0) {
    console.log('MixTopMenu 菜单数据为空');
    return;
  }

  // 查找路径所属的一级菜单
  for (const [index, router] of visibleMenuData.value.entries()) {
    if (router.path === fullPath) {
      selectedKeys.value = [`${router.path}-${index}`];
      return;
    }
    if (router.children) {
      for (const child of router.children) {
        const childFullPath = `${router.path}/${child.path}`;

        // 检查二级菜单
        if (child.path === fullPath || childFullPath === fullPath) {
          selectedKeys.value = [`${router.path}-${index}`];
          console.log('MixTopMenu 找到二级菜单，激活一级菜单');
          return;
        }

        // 检查三级菜单
        if (child.children && child.children.length > 0) {
          for (const threeLevel of child.children) {
            const threeFullPath = `${router.path}/${threeLevel.path}`;

            if (threeLevel.path === fullPath || threeFullPath === fullPath) {
              selectedKeys.value = [`${router.path}-${index}`];
              console.log('MixTopMenu 找到三级菜单，激活一级菜单');
              return;
            }
          }
        }
      }
    }
  }

  console.log('MixTopMenu 未找到匹配的菜单项');
};

defineExpose({ setCurrentMenu });

// 处理菜单选择
const handleMenuSelect = ({ key }) => {
  selectedKeys.value = [key];
};

// 处理一级菜单点击
const handleFirstLevelMenuClick = (router) => {
  try {
    console.log('混合模式一级菜单点击:', router);

    const menuIndex = visibleMenuData.value.findIndex(item => item.path === router.path);
    selectedKeys.value = [`${router.path}-${menuIndex}`];

    // 通知父组件一级菜单选择变化
    emit('firstLevelMenuSelect', router);
  } catch (error) {
    console.error('一级菜单点击错误:', error);
  }
};
</script>

<style scoped>
.mix-top-menu {
  flex: 1;
  display: flex;
  justify-content: flex-start;
  overflow-x: auto;
  overflow-y: hidden;
  max-width: 100%;
}

/* 隐藏滚动条但保持滚动功能 */
.mix-top-menu::-webkit-scrollbar {
  height: 0;
  display: none;
}

.mix-top-menu-container {
  border: none;
  background: transparent;
  line-height: 48px;
  white-space: nowrap;
  min-width: max-content;
}

.mix-top-menu-container :deep(.ant-menu-item) {
  margin: 0 4px;
  padding: 0 12px;
  border-radius: 6px;
  height: 36px;
  line-height: 36px;
  display: inline-flex;
  align-items: center;
}

.mix-top-menu-container :deep(.ant-menu-item-selected) {
  background-color: var(--primary-color);
  color: #fff;
}

.mix-top-menu-container :deep(.ant-menu-item-selected .anticon) {
  color: #fff;
}

.mix-top-menu-container :deep(.ant-menu-item:hover) {
  background-color: rgba(22, 119, 255, 0.1);
}

.mix-top-menu-container :deep(.ant-menu-item-selected:hover) {
  background-color: var(--primary-color);
  color: #fff;
}
</style>
