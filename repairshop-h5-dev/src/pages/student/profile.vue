<template>
  <view class="page">
    <PageHeader title="我的" :status-bar-height="statusBarHeight" />

    <!-- 占位，避免内容被固定头部遮挡 -->
    <view :style="{ height: statusBarHeight + 44 + 'px' }"></view>

    <!-- 用户信息区 -->
    <view class="profile-card">
      <image class="avatar" :src="avatarUrl" mode="aspectFill"></image>
      <view class="info">
        <text class="name">{{ userName }}</text>
        <text class="phone">手机号：{{ userPhone }}</text>
        <text v-if="account" class="account">账号：{{ account }}</text>
      </view>
    </view>

    <!-- 菜单列表 -->
    <view class="menu-list">
      <view class="menu-row" @click="goOrders">
        <view class="menu-left">
          <image class="menu-icon" src="/static/icons/orders.svg" mode="aspectFit"></image>
          <text class="menu-label">我的工单</text>
        </view>
        <image class="menu-arrow" src="/static/icons/arrow-right.svg" mode="aspectFit"></image>
      </view>
      <view class="menu-row" @click="goFeedback">
        <view class="menu-left">
          <image class="menu-icon" src="/static/icons/feedback.svg" mode="aspectFit"></image>
          <text class="menu-label">意见反馈</text>
        </view>
        <image class="menu-arrow" src="/static/icons/arrow-right.svg" mode="aspectFit"></image>
      </view>
    </view>

    <!-- 退出登录 -->
    <view class="logout-btn" @click="handleLogout">
      <text class="logout-btn-text">退出登录</text>
    </view>
  </view>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import PageHeader from '@/components/PageHeader.vue'
import { logout as logoutApi, getUserInfoApi } from '@/api/auth'
import {
  getUserInfo,
  setUserInfo,
  displayName,
  displayPhone,
  redirectToLogin
} from '@/utils/auth'

const statusBarHeight = ref(20)
const userName = ref('')
const userPhone = ref('')
const account = ref('')
const avatarUrl = ref('/static/images/avatar-student.svg')
const loggingOut = ref(false)

const applyLocalUser = () => {
  const user = getUserInfo()
  userName.value = displayName(user)
  userPhone.value = displayPhone(user)
  account.value = user.account || ''
  if (user.avatar) avatarUrl.value = user.avatar
}

const loadUser = async () => {
  applyLocalUser()
  try {
    const res = await getUserInfoApi()
    const user = setUserInfo(res.data || {})
    userName.value = displayName(user)
    userPhone.value = displayPhone(user)
    account.value = user.account || ''
    if (user.avatar) avatarUrl.value = user.avatar
  } catch (err) {
    // 401 由 request 全局处理跳转登录
  }
}

onMounted(() => {
  const info = uni.getSystemInfoSync()
  statusBarHeight.value = info.statusBarHeight || 20
})

onShow(() => {
  loadUser()
})

const goOrders = () => uni.navigateTo({ url: '/pages/student/orders' })
const goFeedback = () => uni.navigateTo({ url: '/pages/student/feedback' })

const handleLogout = () => {
  if (loggingOut.value) return
  uni.showModal({
    title: '提示',
    content: '确定要退出登录吗？',
    success: async (res) => {
      if (!res.confirm) return
      loggingOut.value = true
      uni.showLoading({ title: '退出中...' })
      try {
        await logoutApi()
      } catch (e) {
      } finally {
        uni.hideLoading()
        loggingOut.value = false
        redirectToLogin()
      }
    }
  })
}
</script>

<style lang="scss" scoped>
.page {
  min-height: 100vh;
  padding: 12px 16px 30px;
  background-color: #F8F8F8;
}

.profile-card {
  background-color: #FFFFFF;
  border-radius: 12px;
  padding: 20px 16px;
  display: flex;
  align-items: center;
  gap: 16px;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
}

.avatar {
  width: 50px;
  height: 50px;
  border-radius: 50%;
}

.info {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.name {
  color: #333333;
  font-size: 16px;
  font-weight: 500;
  line-height: 28px;
}

.phone,
.account {
  color: #999999;
  font-size: 14px;
  line-height: 24px;
}

.menu-list {
  margin-top: 12px;
  background-color: #FFFFFF;
  border-radius: 12px;
  padding: 0 16px;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
}

.menu-row {
  height: 56px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  border-bottom: 1px solid #F3F4F6;
}
.menu-row:last-child {
  border-bottom: none;
}

.menu-left {
  display: flex;
  align-items: center;
  gap: 8px;
}

.menu-icon {
  width: 18px;
  height: 18px;
}

.menu-label {
  color: #364153;
  font-size: 14px;
  line-height: 24px;
}

.menu-arrow {
  width: 20px;
  height: 20px;
}

.logout-btn {
  margin-top: 24px;
  height: 56px;
  background-color: #FFFFFF;
  border-radius: 12px;
  display: flex;
  justify-content: center;
  align-items: center;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
}

.logout-btn-text {
  color: #FB2C36;
  font-size: 16px;
  font-weight: 500;
  line-height: 24px;
}
</style>
