<template>
  <view class="page">
    <!-- 标签栏 -->
    <view class="tabs">
      <view
        class="tab"
        v-for="(tab, index) in tabs"
        :key="index"
        :class="{ active: currentTab === index }"
        @click="currentTab = index"
      >
        <text class="tab-text" :class="{ active: currentTab === index }">{{ tab }}</text>
        <view class="tab-line" v-if="currentTab === index"></view>
      </view>
    </view>

    <!-- 订单列表 -->
    <view class="order-list">
      <view class="order-item" v-for="(order, index) in filteredOrders" :key="index" @click="goDetail(order)">
        <view class="order-header">
          <view class="order-time">
            <image class="order-time-icon" src="/static/icons/clock.svg" mode="aspectFit"></image>
            <text class="order-time-text">{{ order.time }}</text>
          </view>
          <text class="order-status" :class="statusClass(order.status)">{{ order.status }}</text>
        </view>

        <view class="order-title">{{ order.title }}</view>
        <view class="order-location">
          <image class="order-location-icon" src="/static/icons/location.svg" mode="aspectFit"></image>
          <text class="order-location-text">{{ order.location }}</text>
        </view>

        <view class="order-footer">
          <view class="type-tag" :class="order.type === '预约维修' ? 'orange' : 'blue'">
            <text class="type-tag-text" :class="order.type === '预约维修' ? 'orange' : 'blue'">{{ order.type }}</text>
          </view>

          <view class="order-actions">
            <template v-if="order.status === '待接单'">
              <view class="action-btn outline" @click="cancelOrder(order)">
                <text class="action-btn-text outline">取消工单</text>
              </view>
            </template>
            <template v-else-if="order.status === '维修中'">
              <view class="action-btn outline" @click="contactMaster(order)">
                <text class="action-btn-text outline">联系师傅</text>
              </view>
            </template>
            <template v-else-if="order.status === '待取车'">
              <text class="order-price">¥{{ order.price }}</text>
              <view class="action-btn primary" @click.stop="goDetail(order)">
                <text class="action-btn-text primary">确认取车</text>
              </view>
            </template>
            <template v-else-if="order.status === '已完成'">
              <view class="action-btn outline" @click="reviewOrder(order)">
                <text class="action-btn-text outline">评价</text>
              </view>
            </template>
          </view>
        </view>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, computed } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import { cancelMyWorkOrder, listMyWorkOrders } from '@/api/workOrder'

const tabs = ref(['全部', '待接单', '维修中', '已完成'])
const currentTab = ref(0)
const orders = ref([])
const statusMap = { '0': '待接单', '1': '待到店', '2': '维修中', '3': '待取车', '4': '已完成', '5': '已取消', '6': '已爽约' }
const typeMap = { '1': '在线报修', '2': '预约维修', '3': '紧急救援' }

const formatTime = (value) => value ? String(value).replace('T', ' ').slice(0, 16) : ''
const normalizeOrder = (item) => ({
  ...item,
  time: formatTime(item.createTime),
  status: statusMap[String(item.repairOrder)] || '未知状态',
  type: typeMap[String(item.type)] || '未知类型',
  location: item.locationDetail || item.location || item.stationName || '未填写位置',
  price: Number(item.totalAmount || 0).toFixed(2)
})

const loadOrders = async () => {
  try {
    const res = await listMyWorkOrders({ pageNum: 1, pageSize: 100 })
    orders.value = (res.rows || []).map(normalizeOrder)
  } catch (e) {
    orders.value = []
    uni.showToast({ title: e?.msg || '工单加载失败', icon: 'none' })
  }
}

onShow(loadOrders)

const filteredOrders = computed(() => {
  if (currentTab.value === 0) return orders.value
  if (currentTab.value === 1) return orders.value.filter(o => o.status === '待接单')
  if (currentTab.value === 2) return orders.value.filter(o => ['待到店', '维修中', '待取车'].includes(o.status))
  if (currentTab.value === 3) return orders.value.filter(o => o.status === '已完成')
  return orders.value
})

const statusClass = (status) => {
  if (['待接单', '待到店', '维修中'].includes(status)) return 'blue'
  if (status === '待取车') return 'orange'
  if (status === '已完成') return 'gray'
  return 'blue'
}

const cancelOrder = (order) => {
  uni.showModal({
    title: '取消工单',
    content: `确定取消「${order.title}」工单吗？`,
    success: async (res) => {
      if (res.confirm) {
        try {
          await cancelMyWorkOrder(order.id)
          uni.showToast({ title: '已取消', icon: 'success' })
          await loadOrders()
        } catch (e) {
          uni.showToast({ title: e?.msg || '取消失败', icon: 'none' })
        }
      }
    }
  })
}

const contactMaster = (order) => {
  if (!order.repairmanPhone) return uni.showToast({ title: '暂未分配维修师傅', icon: 'none' })
  uni.makePhoneCall({ phoneNumber: order.repairmanPhone })
}

const reviewOrder = (order) => goReview(order)

const goDetail = (order) => {
  uni.navigateTo({ url: `/pages/student/order-detail?id=${order.id}` })
}

const goReview = (order) => {
  uni.navigateTo({ url: `/pages/student/review?orderId=${order?.id || ''}` })
}
</script>

<style lang="scss" scoped>
.page {
  min-height: 100vh;
  padding: 12px 16px 30px;
  background-color: #F8F8F8;
}

.tabs {
  display: flex;
  justify-content: space-around;
  background-color: #FFFFFF;
  border-radius: 12px;
  padding: 0 4px;
  margin-bottom: 12px;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
}

.tab {
  position: relative;
  height: 44px;
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 0 12px;
}

.tab-text {
  color: #6B7280;
  font-size: 15px;
}

.tab-text.active {
  color: #1677FF;
  font-weight: 500;
}

.tab-line {
  position: absolute;
  bottom: 6px;
  left: 50%;
  transform: translateX(-50%);
  width: 20px;
  height: 3px;
  background-color: #1677FF;
  border-radius: 2px;
}

.order-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.order-item {
  background-color: #FFFFFF;
  border-radius: 12px;
  padding: 14px 16px 16px;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
}

.order-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 10px;
}

.order-time {
  display: flex;
  align-items: center;
  gap: 4px;
}

.order-time-icon {
  width: 12px;
  height: 12px;
  color: #9CA3AF;
}

.order-time-text {
  color: #9CA3AF;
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
.order-status.orange {
  color: #FF7D00;
}
.order-status.gray {
  color: #9CA3AF;
}

.order-title {
  color: #1E2939;
  font-size: 16px;
  font-weight: 500;
  line-height: 24px;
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
  color: #9CA3AF;
}

.order-location-text {
  color: #9CA3AF;
  font-size: 12px;
  line-height: 16px;
}

.order-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: 12px;
  padding-top: 12px;
  border-top: 1px solid #F3F4F6;
}

.type-tag {
  padding: 4px 10px;
  border-radius: 4px;
}

.type-tag.blue {
  background-color: #F0F7FF;
}

.type-tag.orange {
  background-color: #FFF7ED;
}

.type-tag-text {
  font-size: 12px;
}

.type-tag-text.blue {
  color: #1677FF;
}

.type-tag-text.orange {
  color: #FF7D00;
}

.order-actions {
  display: flex;
  align-items: center;
  gap: 10px;
}

.order-price {
  color: #1E2939;
  font-size: 18px;
  font-weight: 600;
}

.action-btn {
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 0 14px;
  height: 32px;
  border-radius: 16px;
}

.action-btn.outline {
  border: 1px solid #E5E7EB;
  background-color: #FFFFFF;
}

.action-btn.primary {
  background-color: #1677FF;
}

.action-btn-text {
  font-size: 13px;
}

.action-btn-text.outline {
  color: #6B7280;
}

.action-btn-text.primary {
  color: #FFFFFF;
}
</style>
