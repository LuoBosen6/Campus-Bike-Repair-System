import { defineStore } from 'pinia';
import { ref } from 'vue';

export const useLoadingStore = defineStore('loading', () => {
  const visible = ref(false);
  const tip = ref('加载中...');
  // 计数器：支持多个请求同时 loading，全部完成后才隐藏
  const count = ref(0);

  const show = (options = {}) => {
    if (options.tip) tip.value = options.tip;
    count.value++;
    visible.value = true;
  };

  const hide = () => {
    count.value = Math.max(0, count.value - 1);
    if (count.value === 0) {
      visible.value = false;
      tip.value = '加载中...';
    }
  };

  return { visible, tip, show, hide };
});
