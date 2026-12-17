<template>
  <view class="page-header" :style="{ paddingTop: statusBarHeight + 'px' }">
    <view class="ph-bar">
      <view v-if="showBack" class="ph-back" @click="onBack" hover-class="ph-back-hover">
        <image class="ph-back-icon" src="/static/icons/back.svg" mode="aspectFit"></image>
      </view>
      <text class="ph-title">{{ title }}</text>
      <view v-if="rightText" class="ph-right" @click="onRight">
        <text class="ph-right-text">{{ rightText }}</text>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, onMounted } from 'vue'

const props = defineProps({
  title: { type: String, default: '' },
  showBack: { type: Boolean, default: true },
  rightText: { type: String, default: '' },
  statusBarHeight: { type: Number, default: 20 }
})
const emit = defineEmits(['back', 'right'])

const onBack = () => {
  if (props.showBack) {
    emit('back')
    uni.navigateBack({ delta: 1, fail: () => uni.reLaunch({ url: '/pages/student/home' }) })
  }
}
const onRight = () => emit('right')
</script>

<style lang="scss" scoped>
.page-header {
  width: 100%;
  background-color: #1677FF;
  position: fixed;
  top: 0;
  left: 0;
  z-index: 100;
}
.ph-bar {
  height: 44px;
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
}
.ph-back {
  position: absolute;
  left: 4px;
  top: 0;
  width: 40px;
  height: 44px;
  display: flex;
  align-items: center;
  justify-content: center;
}
.ph-back-hover {
  opacity: 0.7;
}
.ph-back-icon {
  width: 24px;
  height: 24px;
}
.ph-title {
  color: #FFFFFF;
  font-size: 18px;
  font-weight: 500;
  letter-spacing: 1.2px;
  line-height: 32px;
}
.ph-right {
  position: absolute;
  right: 16px;
  top: 0;
  height: 44px;
  display: flex;
  align-items: center;
}
.ph-right-text {
  color: #FFFFFF;
  font-size: 14px;
  line-height: 20px;
}
</style>
