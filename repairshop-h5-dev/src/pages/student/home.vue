<template>
  <view class="home-page">
    <CustomNavBar />

    <view class="home-content" :style="{ paddingTop: contentTop + 'px' }">
      <!-- 用户信息 -->
      <view class="profile-card" @click="goProfile">
        <image class="avatar" src="/static/images/avatar-student.svg" mode="aspectFill"></image>
        <view class="profile-info">
          <text class="profile-name">{{ userName }}</text>
          <text class="profile-phone">手机号：{{ userPhone }}</text>
        </view>
        <image class="profile-arrow" src="/static/icons/arrow-right.svg" mode="aspectFit"></image>
      </view>

      <!-- 功能菜单 -->
      <view class="menu-card">
        <view class="menu-grid">
          <view class="menu-item blue" @click="goPage('/pages/student/repair')">
            <view class="menu-icon-wrap blue-bg">
              <image class="menu-icon" src="/static/icons/repair.svg" mode="aspectFit"></image>
            </view>
            <text class="menu-title">在线报修</text>
            <text class="menu-desc">快速提交故障</text>
          </view>
          <view class="menu-item orange" @click="goPage('/pages/student/book')">
            <view class="menu-icon-wrap orange-bg">
              <image class="menu-icon" src="/static/icons/book.svg" mode="aspectFit"></image>
            </view>
            <text class="menu-title">预约维修</text>
            <text class="menu-desc">预约时间上门</text>
          </view>
          <view class="menu-item purple" @click="goPage('/pages/student/orders')">
            <view class="menu-icon-wrap purple-bg">
              <image class="menu-icon" src="/static/icons/orders.svg" mode="aspectFit"></image>
            </view>
            <text class="menu-title">我的工单</text>
            <text class="menu-desc">查看维修进度</text>
          </view>
          <view class="menu-item red" @click="goPage('/pages/student/emergency')">
            <view class="menu-icon-wrap red-bg">
              <image class="menu-icon" src="/static/icons/emergency.svg" mode="aspectFit"></image>
            </view>
            <text class="menu-title">紧急救援</text>
            <text class="menu-desc">紧急情况快速响应</text>
          </view>
        </view>
      </view>

      <!-- 最近工单 -->
      <view class="section-card">
        <view class="section-header">
          <text class="section-title">最近工单</text>
          <view class="section-more" @click="goPage('/pages/student/orders')">
            <text class="section-more-text">更多</text>
            <image class="section-more-icon" src="/static/icons/arrow-right.svg" mode="aspectFit"></image>
          </view>
        </view>
        <view class="order-card" v-if="recentOrder" @click="goPage(`/pages/student/order-detail?id=${recentOrder.id}`)">
          <view class="order-meta">
            <view class="order-time">
              <image class="order-time-icon" src="/static/icons/clock.svg" mode="aspectFit"></image>
              <text class="order-time-text">{{ formatTime(recentOrder.createTime) }}</text>
            </view>
            <text class="order-status blue">{{ statusText(recentOrder.repairOrder) }}</text>
          </view>
          <view class="order-body">
            <text class="order-title">{{ recentOrder.title || recentOrder.description }}</text>
            <view class="order-location">
              <image class="order-location-icon" src="/static/icons/location.svg" mode="aspectFit"></image>
              <text class="order-location-text">{{ recentOrder.locationDetail || recentOrder.location || recentOrder.stationName || '未填写位置' }}</text>
            </view>
          </view>
        </view>
        <view class="order-card" v-else><text class="order-location-text">暂无工单</text></view>
      </view>

      <!-- 附近维修点 -->
      <view class="section-card">
        <view class="section-header">
          <text class="section-title">附近维修点</text>
          <view class="section-more" @click="goPage('/pages/student/stations')">
            <text class="section-more-text">更多</text>
            <image class="section-more-icon" src="/static/icons/arrow-right.svg" mode="aspectFit"></image>
          </view>
        </view>
        <scroll-view class="station-scroll" scroll-x="true" show-scrollbar="false">
          <view class="station-card" v-for="item in stations" :key="item.id">
            <text class="station-name">{{ item.stationName }}</text>
            <text class="station-area">{{ item.location || '未填写地址' }}</text>
            <text class="station-hours">{{ item.openTime && item.closeTime ? `${item.openTime}-${item.closeTime}` : '营业时间未设置' }}</text>
          </view>
        </scroll-view>
      </view>

      <!-- 底部占位 -->
      <view class="bottom-safe"></view>
    </view>
  </view>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import CustomNavBar from '@/components/CustomNavBar.vue'
import { getUserInfoApi } from '@/api/auth'
import { listMyWorkOrders } from '@/api/workOrder'
import { listStations } from '@/api/repairshop'
import { getUserInfo, setUserInfo, displayName, displayPhone } from '@/utils/auth'

const contentTop = ref(88)
const userName = ref('加载中...')
const userPhone = ref('')

const recentOrder = ref(null)
const stations = ref([])
const statusMap = { '0': '待接单', '1': '待到店', '2': '维修中', '3': '待取车', '4': '已完成', '5': '已取消', '6': '已爽约' }
const statusText = value => statusMap[String(value)] || '未知状态'
const formatTime = value => value ? String(value).replace('T', ' ').slice(0, 16) : ''

const applyLocalUser = () => {
  const user = getUserInfo()
  userName.value = displayName(user)
  userPhone.value = displayPhone(user)
}

const loadUser = async () => {
  applyLocalUser()
  try {
    const res = await getUserInfoApi()
    const user = setUserInfo(res.data || {})
    userName.value = displayName(user)
    userPhone.value = displayPhone(user)
  } catch (err) {
    // 401 由 request 全局处理跳转登录
  }
}

const loadOverview = async () => {
  try {
    const [orderRes, stationRes] = await Promise.all([
      listMyWorkOrders({ pageNum: 1, pageSize: 1 }),
      listStations({ pageNum: 1, pageSize: 5, status: '0' })
    ])
    recentOrder.value = (orderRes.rows || [])[0] || null
    stations.value = stationRes.rows || []
  } catch (e) {
    recentOrder.value = null
    stations.value = []
  }
}

onMounted(() => {
  const systemInfo = uni.getSystemInfoSync()
  const statusBarHeight = systemInfo.statusBarHeight || 20
  contentTop.value = statusBarHeight + 44
})

onShow(() => {
  loadUser()
  loadOverview()
})

const goPage = (url) => {
  uni.navigateTo({ url })
}

const goProfile = () => {
  uni.navigateTo({ url: '/pages/student/profile' })
}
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
  display: flex;
  flex-direction: column;
  justify-content: center;
}

.profile-name {
  color: #333333;
  font-size: 16px;
  font-weight: 500;
  line-height: 28px;
}

.profile-phone {
  color: #999999;
  font-size: 14px;
  line-height: 24px;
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
.menu-item.red {
  background-color: #FFEDED;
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
.menu-icon-wrap.red-bg {
  background-color: #FA6566;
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

.order-status.blue {
  color: #2B7FFF;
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

.station-scroll {
  white-space: nowrap;
}

.station-card {
  width: 240px;
  height: 88px;
  margin-right: 12px;
  padding: 16px;
  background-color: #F8F9FB;
  border-radius: 12px;
  display: inline-flex;
  flex-direction: column;
  gap: 4px;
}

.station-card:last-child {
  margin-right: 0;
}

.station-name {
  color: #333333;
  font-size: 14px;
  font-weight: 500;
  line-height: 22.5px;
}

.station-area {
  color: #6B7280;
  font-size: 12px;
  line-height: 16px;
}

.station-hours {
  color: #999999;
  font-size: 12px;
  line-height: 16px;
}

.bottom-safe {
  height: 30px;
}
</style>
