<template>
  <view class="home-page">
    <CustomNavBar />

    <view class="home-content" :style="{ paddingTop: contentTop + 'px' }">
      <!-- 用户信息 -->
      <view class="profile-card" @click="goProfile">
        <image class="avatar" src="/static/images/avatar-master.svg" mode="aspectFill"></image>
        <view class="profile-info">
          <view class="profile-name-row">
            <text class="profile-name">{{ userName }}</text>
            <text v-if="roleTag" class="profile-role-tag">{{ roleTag }}</text>
            <text class="profile-phone-inline">手机号 · {{ userPhone }}</text>
          </view>
          <view class="profile-status">
            <text class="status-label">接单状态</text>
            <view class="status-toggle" :class="{ active: accepting }" @click.stop="toggleAccepting">
              <view class="status-toggle-dot" :class="{ active: accepting }"></view>
            </view>
          </view>
        </view>
        <image class="profile-arrow" src="/static/icons/arrow-right.svg" mode="aspectFit"></image>
      </view>

      <!-- 功能菜单 -->
      <view class="menu-card">
        <view class="menu-grid">
          <view class="menu-item purple" @click="goPage('/pages/master/dispatch')">
            <view class="menu-icon-wrap purple-bg">
              <image class="menu-icon" src="/static/icons/dispatch.svg" mode="aspectFit"></image>
            </view>
            <text class="menu-title">工单调度</text>
            <text class="menu-desc">查看工单调度详情</text>
          </view>
          <view class="menu-item blue" @click="goPage('/pages/master/parts')">
            <view class="menu-icon-wrap blue-bg">
              <image class="menu-icon" src="/static/icons/parts.svg" mode="aspectFit"></image>
            </view>
            <text class="menu-title">配件管理</text>
            <text class="menu-desc">配件管理与说明</text>
          </view>
          <view class="menu-item orange" @click="goPage('/pages/master/mechanics')">
            <view class="menu-icon-wrap orange-bg">
              <image class="menu-icon" src="/static/icons/mechanics.svg" mode="aspectFit"></image>
            </view>
            <text class="menu-title">维修师傅</text>
            <text class="menu-desc">管理维修师傅状态</text>
          </view>
          <view class="menu-item green" @click="goPage('/pages/master/bills')">
            <view class="menu-icon-wrap green-bg">
              <image class="menu-icon" src="/static/icons/bills.svg" mode="aspectFit"></image>
            </view>
            <text class="menu-title">账单明细</text>
            <text class="menu-desc">查看已完成工单收益</text>
          </view>
        </view>
      </view>

      <!-- 紧急救援 -->
      <view class="section-card">
        <view class="section-header center">
          <text class="section-title">紧急救援</text>
        </view>
        <view class="emergency-card" v-if="firstEmergency">
          <view class="emergency-bg-circle"></view>
          <view class="emergency-main">
            <view class="emergency-info">
              <text class="emergency-title">{{ firstEmergency.title || firstEmergency.description }}</text>
              <view class="emergency-location">
                <image class="emergency-location-icon" src="/static/icons/location-red.svg" mode="aspectFit"></image>
                <text class="emergency-location-text">{{ orderLocation(firstEmergency) }}</text>
              </view>
            </view>
            <view class="emergency-tag">
              <text class="emergency-tag-text">待处理</text>
            </view>
          </view>
          <view class="emergency-footer">
            <text class="emergency-contact">{{ firstEmergency.userName || '用户' }} · {{ firstEmergency.userPhone || '未留电话' }}</text>
            <view class="emergency-actions">
              <view class="emergency-btn go" @click="goEmergency(firstEmergency)">
                <text class="emergency-btn-text go">查看并接单</text>
              </view>
            </view>
          </view>
        </view>
        <view class="order-card" v-else><text class="order-location-text">暂无待处理紧急救援</text></view>
      </view>

      <!-- 待处理工单 -->
      <view class="section-card">
        <view class="section-header">
          <text class="section-title">待处理工单</text>
          <view class="section-more" @click="goPage('/pages/master/orders')">
            <text class="section-more-text">更多</text>
            <image class="section-more-icon" src="/static/icons/arrow-right.svg" mode="aspectFit"></image>
          </view>
        </view>
        <view class="order-card" v-if="firstPending" @click="goOrder(firstPending)">
          <view class="order-meta">
            <view class="order-time">
              <image class="order-time-icon" src="/static/icons/clock.svg" mode="aspectFit"></image>
              <text class="order-time-text">{{ formatTime(firstPending.createTime) }}</text>
            </view>
            <text class="order-status red">待接单</text>
          </view>
          <view class="order-body">
            <text class="order-title">{{ firstPending.title || firstPending.description }}</text>
            <view class="order-location">
              <image class="order-location-icon" src="/static/icons/location.svg" mode="aspectFit"></image>
              <text class="order-location-text">{{ orderLocation(firstPending) }}</text>
            </view>
          </view>
        </view>
        <view class="order-card" v-else><text class="order-location-text">暂无待处理工单</text></view>
      </view>

      <view class="bottom-safe"></view>
    </view>
  </view>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import CustomNavBar from '@/components/CustomNavBar.vue'
import { getUserInfoApi } from '@/api/auth'
import { updateRepairman } from '@/api/repairshop'
import { listMasterWorkOrders } from '@/api/workOrder'
import { getUserInfo, setUserInfo, displayName, displayPhone } from '@/utils/auth'

const contentTop = ref(88)
const accepting = ref(true)
const userName = ref('加载中...')
const userPhone = ref('')
const roleTag = ref('维修师傅')
const firstPending = ref(null)
const firstEmergency = ref(null)
const formatTime = value => value ? String(value).replace('T', ' ').slice(0, 16) : ''
const orderLocation = order => order.locationDetail || order.location || order.stationName || '未填写位置'

const resolveMasterTag = (user = {}) => {
  if (user.stationName) return user.stationName
  if (user.jobNumber) return `工号 ${user.jobNumber}`
  return '维修师傅'
}

const applyLocalUser = () => {
  const user = getUserInfo()
  userName.value = displayName(user)
  userPhone.value = displayPhone(user)
  roleTag.value = resolveMasterTag(user)
  if (user.acceptingOrders !== undefined && user.acceptingOrders !== null && user.acceptingOrders !== '') {
    accepting.value = String(user.acceptingOrders) === '1'
  } else {
    const saved = uni.getStorageSync('acceptStatus')
    if (typeof saved === 'boolean') accepting.value = saved
  }
}

const loadUser = async () => {
  applyLocalUser()
  try {
    const res = await getUserInfoApi('master')
    const user = setUserInfo(res.data || {}, 'master')
    userName.value = displayName(user)
    userPhone.value = displayPhone(user)
    roleTag.value = resolveMasterTag(user)
    if (user.acceptingOrders !== undefined && user.acceptingOrders !== null && user.acceptingOrders !== '') {
      accepting.value = String(user.acceptingOrders) === '1'
    }
  } catch (err) {
    // 401 由 request 全局处理跳转登录
  }
}

const loadPendingOrders = async () => {
  try {
    const res = await listMasterWorkOrders({ available: true, repairOrder: '0', pageNum: 1, pageSize: 20 })
    const rows = res.rows || []
    firstPending.value = rows[0] || null
    firstEmergency.value = rows.find(item => String(item.type) === '3') || null
  } catch (e) {
    firstPending.value = null
    firstEmergency.value = null
  }
}

onMounted(() => {
  const systemInfo = uni.getSystemInfoSync()
  const statusBarHeight = systemInfo.statusBarHeight || 20
  contentTop.value = statusBarHeight + 44
})

onShow(() => {
  loadUser()
  loadPendingOrders()
})

const goPage = (url) => {
  uni.navigateTo({ url })
}

const goProfile = () => {
  uni.navigateTo({ url: '/pages/master/profile' })
}

const toggleAccepting = async () => {
  const next = !accepting.value
  const user = getUserInfo()
  try {
    await updateRepairman({ id: user.id, acceptingOrders: next ? '1' : '0' })
    accepting.value = next
    uni.setStorageSync('acceptStatus', next)
    uni.showToast({ title: next ? '已开启接单' : '已暂停接单', icon: 'none' })
  } catch (e) { uni.showToast({ title: e?.msg || '状态更新失败', icon: 'none' }) }
}

const goOrder = () => uni.navigateTo({ url: '/pages/master/dispatch' })
const goEmergency = order => goOrder(order)
</script>

<style lang="scss" scoped>
.home-page {
  min-height: 100vh;
  background-color: #F8F8F8;
}

.home-content {
  padding-left: 16px;
  padding-right: 16px;
}

.profile-card {
  height: 52px;
  margin-top: 18px;
  display: flex;
  align-items: center;
  position: relative;
}

.avatar {
  width: 50px;
  height: 50px;
  border-radius: 50%;
}

.profile-info {
  margin-left: 18px;
  flex: 1;
  display: flex;
  flex-direction: column;
  justify-content: center;
  overflow: hidden;
}

.profile-name-row {
  display: flex;
  align-items: baseline;
  gap: 10px;
}

.profile-name {
  color: #333333;
  font-size: 16px;
  font-weight: 500;
  line-height: 28px;
}

.profile-role-tag {
  flex-shrink: 0;
  padding: 2px 8px;
  border-radius: 999px;
  background-color: #E6F4FF;
  color: #1677FF;
  font-size: 12px;
  line-height: 18px;
}

.profile-phone-inline {
  color: #999999;
  font-size: 14px;
  line-height: 28px;
}

.profile-status {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-top: 4px;
}

.status-label {
  color: #999999;
  font-size: 12px;
  line-height: 16px;
}

.status-toggle {
  width: 40px;
  height: 20px;
  padding: 4px;
  background-color: #D1D5DC;
  border-radius: 9999px;
  display: flex;
  align-items: center;
  transition: background-color 0.2s ease;
}

.status-toggle.active {
  background-color: #1677FF;
}

.status-toggle-dot {
  width: 12px;
  height: 12px;
  background-color: #FFFFFF;
  border-radius: 50%;
  transition: transform 0.2s ease;
}

.status-toggle-dot.active {
  transform: translateX(20px);
}

.profile-arrow {
  width: 16px;
  height: 16px;
  color: #6B7280;
  position: absolute;
  right: 0;
  top: 50%;
  transform: translateY(-50%);
}

.menu-card {
  margin-top: 16px;
  padding: 16px;
  background-color: #FFFFFF;
  border-radius: 12px;
  box-shadow: 0px 4px 12px 0px rgba(0, 0, 0, 0.05);
}

.menu-grid {
  display: flex;
  flex-wrap: wrap;
  justify-content: space-between;
}

.menu-item {
  width: calc(50% - 8px);
  height: 108px;
  margin-bottom: 16px;
  padding: 12px;
  border-radius: 12px;
  display: flex;
  flex-direction: column;
  align-items: center;
}

.menu-item:nth-last-child(-n+2) {
  margin-bottom: 0;
}

.menu-item.blue {
  background-color: #E6F4FF;
}
.menu-item.orange {
  background-color: #FFF7ED;
}
.menu-item.purple {
  background-color: #FAF5FF;
}
.menu-item.green {
  background-color: #ECFFF3;
}

.menu-icon-wrap {
  width: 40px;
  height: 40px;
  border-radius: 9999px;
  display: flex;
  justify-content: center;
  align-items: center;
  margin-bottom: 4px;
  box-shadow: 0px 1px 2px 0px rgba(0, 0, 0, 0.05);
}

.menu-icon-wrap.blue-bg {
  background-color: #1677FF;
}
.menu-icon-wrap.orange-bg {
  background-color: #FB923C;
}
.menu-icon-wrap.purple-bg {
  background-color: #C084FC;
}
.menu-icon-wrap.green-bg {
  background-color: #44D179;
}

.menu-icon {
  width: 24px;
  height: 24px;
  color: #FFFFFF;
}

.menu-title {
  margin-top: 4px;
  color: #1F2937;
  font-size: 14px;
  font-weight: 500;
  line-height: 20px;
}

.menu-desc {
  margin-top: 4px;
  color: #6B7280;
  font-size: 12px;
  line-height: 16px;
}

.section-card {
  margin-top: 16px;
  padding: 16px;
  background-color: #FFFFFF;
  border-radius: 12px;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
}

.section-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 16px;
}

.section-header.center {
  justify-content: center;
}

.section-title {
  color: #1F2937;
  font-size: 16px;
  font-weight: 500;
  line-height: 28px;
}

.section-more {
  display: flex;
  align-items: center;
  gap: 2px;
}

.section-more-text {
  color: #6B7280;
  font-size: 14px;
  line-height: 20px;
}

.section-more-icon {
  width: 16px;
  height: 16px;
  color: #6B7280;
}

.emergency-card {
  position: relative;
  padding: 17px;
  background-color: #FFF5F5;
  border-radius: 12px;
  overflow: hidden;
}

.emergency-bg-circle {
  width: 64px;
  height: 64px;
  background-color: #FFE2E2;
  border-radius: 50%;
  position: absolute;
  right: -15px;
  top: -31px;
}

.emergency-main {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  position: relative;
  z-index: 1;
}

.emergency-info {
  display: flex;
  flex-direction: column;
}

.emergency-title {
  color: #C10007;
  font-size: 14px;
  font-weight: 500;
  line-height: 20px;
}

.emergency-location {
  display: flex;
  align-items: center;
  gap: 4px;
  margin-top: 4px;
}

.emergency-location-icon {
  width: 12px;
  height: 12px;
  color: #FB2C36;
}

.emergency-location-text {
  color: #FB2C36;
  font-size: 12px;
  line-height: 16px;
}

.emergency-tag {
  padding: 4px 8px;
  background-color: #FB2C36;
  border-radius: 4px;
  opacity: 0.9;
}

.emergency-tag-text {
  color: #FFFFFF;
  font-size: 10px;
  line-height: 15px;
}

.emergency-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: 12px;
  padding-top: 12px;
  border-top: 1px solid #FFE2E2;
  position: relative;
  z-index: 1;
}

.emergency-contact {
  color: #FB2C36;
  font-size: 12px;
  line-height: 16px;
}

.emergency-actions {
  display: flex;
  gap: 8px;
}

.emergency-btn {
  padding: 6px 16px;
  border-radius: 9999px;
  display: flex;
  justify-content: center;
  align-items: center;
}

.emergency-btn.ignore {
  background-color: #FFFFFF;
  border: 1px solid #FFC9C9;
}

.emergency-btn.go {
  background-color: #FB2C36;
  box-shadow: 0px 1px 2px -1px #FFC9C9, 0px 1px 3px 0px #FFC9C9;
}

.emergency-btn-text {
  font-size: 12px;
  font-weight: 500;
  line-height: 16px;
}

.emergency-btn-text.ignore {
  color: #FB2C36;
}

.emergency-btn-text.go {
  color: #FFFFFF;
}

.order-card {
  padding: 12px 16px 16px;
  background-color: #F8F9FB;
  border-radius: 12px;
}

.order-meta {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-bottom: 8px;
  border-bottom: 1px solid #F9FAFB;
}

.order-time {
  display: flex;
  align-items: center;
  gap: 4px;
}

.order-time-icon {
  width: 12px;
  height: 12px;
  color: #6A7282;
}

.order-time-text {
  color: #6A7282;
  font-size: 12px;
  line-height: 16px;
}

.order-status {
  font-size: 14px;
  line-height: 20px;
}

.order-status.red {
  color: #FB2C36;
}

.order-body {
  padding-top: 4px;
}

.order-title {
  color: #1E2939;
  font-size: 14px;
  font-weight: 500;
  line-height: 28px;
}

.order-location {
  display: flex;
  align-items: center;
  gap: 4px;
  margin-top: 2px;
}

.order-location-icon {
  width: 12px;
  height: 12px;
  color: #6A7282;
}

.order-location-text {
  color: #6A7282;
  font-size: 12px;
  line-height: 16px;
}

.bottom-safe {
  height: 30px;
}
</style>
