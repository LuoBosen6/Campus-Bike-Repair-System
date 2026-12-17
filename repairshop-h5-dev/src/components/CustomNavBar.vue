<template>
  <view class="custom-nav" :style="{ paddingTop: statusBarHeight + 'px' }">
    <view class="nav-content" :style="{ height: navHeight + 'px' }">
      <text class="nav-title">校园快修</text>
    </view>
  </view>
</template>

<script setup>
import { ref, onMounted } from 'vue'

const statusBarHeight = ref(20)
const navHeight = ref(44)

onMounted(() => {
  const systemInfo = uni.getSystemInfoSync()
  statusBarHeight.value = systemInfo.statusBarHeight || 20
})
</script>

<style lang="scss" scoped>
.custom-nav {
  width: 100%;
  background-color: #1677FF;
  position: fixed;
  top: 0;
  left: 0;
  z-index: 100;
}

.nav-content {
  display: flex;
  justify-content: center;
  align-items: center;
}

.nav-title {
  color: #FFFFFF;
  font-size: 18px;
  font-weight: 500;
  letter-spacing: 1.2px;
  line-height: 32px;
}
</style>
