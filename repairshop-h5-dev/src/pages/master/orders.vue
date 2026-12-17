<template>
  <view class="page">
    <view class="order-list">
      <view class="order-item" v-for="(order, index) in orders" :key="index">
        <view class="order-header">
          <view class="order-time">
            <image class="order-time-icon" src="/static/icons/clock.svg" mode="aspectFit"></image>
            <text class="order-time-text">{{ order.time }}</text>
          </view>
          <text class="order-status red">{{ order.status }}</text>
        </view>
        <view class="order-body">
          <text class="order-title">{{ order.title }}</text>
          <view class="order-location">
            <image class="order-location-icon" src="/static/icons/location.svg" mode="aspectFit"></image>
            <text class="order-location-text">{{ order.location }}</text>
          </view>
          <text class="order-contact">联系人：{{ order.contact }}</text>
        </view>
        <view class="order-actions">
          <view class="order-btn primary" @click="accept(order)">
            <text class="order-btn-text primary">接单</text>
          </view>
        </view>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import { acceptWorkOrder, listMasterWorkOrders } from '@/api/workOrder'

const orders = ref([])
const loadOrders = async () => {
  try {
    const res = await listMasterWorkOrders({ available: true, repairOrder: '0', pageNum: 1, pageSize: 100 })
    orders.value = (res.rows || []).map(item => ({
      ...item,
      time: item.createTime ? String(item.createTime).replace('T', ' ').slice(0, 16) : '',
      status: '待接单',
      location: item.locationDetail || item.location || item.stationName || '未填写位置',
      contact: `${item.userName || '用户'} ${item.userPhone || ''}`
    }))
  } catch (e) { orders.value = []; uni.showToast({ title: e?.msg || '加载失败', icon: 'none' }) }
}
onShow(loadOrders)

const accept = async (order) => {
  uni.showLoading({ title: '接单中' })
  try {
    await acceptWorkOrder(order.id)
    uni.hideLoading()
    uni.showToast({ title: '接单成功', icon: 'success' })
    await loadOrders()
  } catch (e) { uni.hideLoading(); uni.showToast({ title: e?.msg || '接单失败', icon: 'none' }) }
}

</script>

<style lang="scss" scoped>
.page {
  min-height: 100vh;
  padding: 12px 16px 30px;
  background-color: #F8F8F8;
}

.order-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.order-item {
  background-color: #FFFFFF;
  border-radius: 12px;
  padding: 12px 16px 16px;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
}

.order-header {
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
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.order-title {
  color: #1E2939;
  font-size: 15px;
  font-weight: 500;
  line-height: 26px;
}

.order-location {
  display: flex;
  align-items: center;
  gap: 4px;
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

.order-contact {
  color: #999999;
  font-size: 12px;
}

.order-actions {
  display: flex;
  justify-content: flex-end;
  gap: 10px;
  margin-top: 12px;
}

.order-btn {
  padding: 6px 18px;
  border-radius: 9999px;
  display: flex;
  justify-content: center;
  align-items: center;
}

.order-btn.secondary {
  background-color: #F3F4F6;
}

.order-btn.primary {
  background-color: #1677FF;
}

.order-btn-text {
  font-size: 13px;
  font-weight: 500;
}

.order-btn-text.secondary {
  color: #6B7280;
}

.order-btn-text.primary {
  color: #FFFFFF;
}
</style>
