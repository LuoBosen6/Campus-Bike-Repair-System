<template>
  <view class="page">
    <PageHeader title="我的" :showBack="false" :statusBarHeight="statusBarHeight" />

    <view class="content" :style="{ paddingTop: headerTotal + 'px' }">
      <!-- 用户信息卡 -->
      <view class="profile-card">
        <image class="avatar" :src="avatarUrl" mode="aspectFill"></image>
        <view class="info">
          <text class="name">{{ userName }}</text>
          <text class="phone">手机号 · {{ userPhone }}</text>
          <text v-if="account" class="account">账号 · {{ account }}</text>
        </view>
      </view>

      <!-- 接单状态 -->
      <view class="status-card">
        <view class="status-left">
          <text class="status-label">接单状态</text>
          <text class="status-value" :class="accepting ? 'on' : 'off'">{{ accepting ? '可接单' : '暂停接单' }}</text>
        </view>
        <view class="switch" :class="accepting ? 'switch-on' : 'switch-off'" @click="toggleAccept">
          <view class="switch-knob"></view>
        </view>
      </view>

      <!-- 菜单列表 -->
      <view class="menu-list">
        <view class="menu-row" @click="goReviews">
          <text class="menu-label">我的评价</text>
          <image class="menu-arrow" src="/static/icons/arrow-right.svg" mode="aspectFit"></image>
        </view>
        <view class="menu-row" @click="goSettings">
          <text class="menu-label">服务区域及接单时段设置</text>
          <image class="menu-arrow" src="/static/icons/arrow-right.svg" mode="aspectFit"></image>
        </view>
        <view class="menu-row" @click="goFeedback">
          <text class="menu-label">意见反馈</text>
          <image class="menu-arrow" src="/static/icons/arrow-right.svg" mode="aspectFit"></image>
        </view>
      </view>

      <!-- 退出登录 -->
      <view class="logout-btn" @click="handleLogout">
        <text class="logout-btn-text">退出登录</text>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import PageHeader from '@/components/PageHeader.vue'
import { logout as logoutApi, getUserInfoApi } from '@/api/auth'
import { updateRepairman } from '@/api/repairshop'
import {
  getUserInfo,
  setUserInfo,
  displayName,
  displayPhone,
  redirectToLogin
} from '@/utils/auth'

const statusBarHeight = ref(20)
const headerTotal = ref(64)
const accepting = ref(true)
const userName = ref('')
const userPhone = ref('')
const account = ref('')
const avatarUrl = ref('/static/images/avatar-master.svg')
const loggingOut = ref(false)

const applyLocalUser = () => {
  const user = getUserInfo()
  userName.value = displayName(user)
  userPhone.value = displayPhone(user)
  account.value = user.account || ''
  if (user.avatar) avatarUrl.value = user.avatar
  if (user.acceptingOrders !== undefined && user.acceptingOrders !== null) {
    accepting.value = String(user.acceptingOrders) === '1'
  }
}

const loadUser = async () => {
  applyLocalUser()
  try {
    const res = await getUserInfoApi('master')
    const user = setUserInfo(res.data || {}, 'master')
    userName.value = displayName(user)
    userPhone.value = displayPhone(user)
    account.value = user.account || ''
    if (user.avatar) avatarUrl.value = user.avatar
    accepting.value = String(user.acceptingOrders) === '1'
  } catch (err) {
    // 401 由 request 全局处理跳转登录
  }
}

onMounted(() => {
  try {
    const info = uni.getSystemInfoSync()
    statusBarHeight.value = info.statusBarHeight || 20
    headerTotal.value = statusBarHeight.value + 44
  } catch (e) {}
})

onShow(() => {
  loadUser()
})

const toggleAccept = async () => {
  const user = getUserInfo()
  if (!user.id) return uni.showToast({ title: '未获取到师傅信息', icon: 'none' })
  const next = !accepting.value
  try {
    await updateRepairman({ id: user.id, acceptingOrders: next ? '1' : '0' })
    accepting.value = next
    uni.showToast({ title: next ? '已开启接单' : '已暂停接单', icon: 'none' })
  } catch (e) { uni.showToast({ title: e?.msg || '状态更新失败', icon: 'none' }) }
}

const goReviews = () => uni.navigateTo({ url: '/pages/master/reviews' })
const goSettings = () => uni.navigateTo({ url: '/pages/master/settings' })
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
  background-color: #F8F8F8;
}
.content {
  padding-left: 16px;
  padding-right: 16px;
  padding-bottom: 40px;
}

.profile-card {
  margin-top: 12px;
  background-color: #FFFFFF;
  border-radius: 12px;
  padding: 20px 16px;
  display: flex;
  align-items: center;
  gap: 16px;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
}

.avatar {
  width: 64px;
  height: 64px;
  border-radius: 50%;
}

.info {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.name {
  color: #1E2939;
  font-size: 18px;
  font-weight: 600;
}

.phone,
.account {
  color: #6B7280;
  font-size: 13px;
}

.status-card {
  margin-top: 12px;
  background-color: #FFFFFF;
  border-radius: 12px;
  padding: 0 16px;
  height: 58px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
}

.status-left {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.status-label {
  color: #1E2939;
  font-size: 15px;
  font-weight: 500;
}

.status-value {
  font-size: 12px;
}

.status-value.on {
  color: #1677FF;
}

.status-value.off {
  color: #9CA3AF;
}

.switch {
  width: 50px;
  height: 28px;
  border-radius: 14px;
  position: relative;
  transition: background-color 0.2s;
}

.switch-on {
  background-color: #1677FF;
}

.switch-off {
  background-color: #D1D5DB;
}

.switch-knob {
  position: absolute;
  top: 3px;
  left: 3px;
  width: 22px;
  height: 22px;
  border-radius: 50%;
  background-color: #FFFFFF;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.2);
  transition: transform 0.2s;
}

.switch-on .switch-knob {
  transform: translateX(22px);
}

.menu-list {
  margin-top: 12px;
  background-color: #FFFFFF;
  border-radius: 12px;
  padding: 0 16px;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
}

.menu-row {
  height: 54px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  border-bottom: 1px solid #F3F4F6;
}

.menu-row:last-child {
  border-bottom: none;
}

.menu-label {
  color: #1E2939;
  font-size: 14px;
}

.menu-arrow {
  width: 16px;
  height: 16px;
}

.logout-btn {
  margin-top: 30px;
  height: 50px;
  background-color: #FFFFFF;
  border-radius: 12px;
  display: flex;
  justify-content: center;
  align-items: center;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
}

.logout-btn-text {
  color: #FB2C36;
  font-size: 15px;
  font-weight: 500;
}
</style>
