<template>
  <view class="page">
    <!-- 报修进度 -->
    <view class="card">
      <view class="card-title">报修进度</view>
      <view class="timeline">
        <view
          class="timeline-item"
          v-for="(step, idx) in visibleSteps"
          :key="idx"
          :class="{ last: idx === visibleSteps.length - 1 }"
        >
          <view class="timeline-left">
            <view class="dot" :class="step.done ? 'done' : 'pending'"></view>
            <view class="line" v-if="idx !== visibleSteps.length - 1"></view>
          </view>
          <view class="timeline-body">
            <text class="step-title" :class="step.done ? 'done' : 'pending'">{{ step.title }}</text>
            <text class="step-desc" :class="step.done ? 'done' : 'pending'">{{ step.desc }}</text>
            <text class="step-time" :class="step.done ? 'done' : 'pending'">{{ step.time }}</text>
          </view>
        </view>
      </view>
    </view>

    <!-- 工单信息 -->
    <view class="card">
      <view class="card-title">工单信息</view>
      <view class="info-row" v-for="(row, idx) in infoRows" :key="idx">
        <text class="info-label">{{ row.label }}</text>
        <text class="info-value">{{ row.value }}</text>
      </view>
      <view class="info-row column">
        <text class="info-label">详细描述</text>
        <text class="info-value desc">{{ detail }}</text>
      </view>
    </view>

    <!-- 费用明细 -->
    <view class="card" v-if="showFee">
      <view class="card-title">费用明细</view>
      <view class="fee-row">
        <text class="fee-label">上门费</text>
        <text class="fee-value">¥ {{ fee.visit }}</text>
      </view>
      <view class="fee-row">
        <text class="fee-label">维修工时费及配件</text>
        <text class="fee-value">¥ {{ fee.labor }}</text>
      </view>
      <view class="fee-row total">
        <text class="fee-label">合计</text>
        <text class="fee-total">¥ {{ fee.total }}</text>
      </view>
    </view>

    <view class="bottom-space"></view>

    <!-- 底部操作 -->
    <view class="bottom-bar">
      <template v-if="status === '待取车'">
        <view class="pay-btn" @click="confirmPickup">
          <text class="pay-btn-text">确认取车</text>
        </view>
      </template>
      <template v-else-if="status === '已完成'">
        <view class="pay-btn" @click="goReview">
          <text class="pay-btn-text">去评价</text>
        </view>
      </template>
      <template v-else-if="status === '待接单' || status === '已提交'">
        <view class="cancel-btn" @click="cancelOrder">
          <text class="cancel-btn-text">取消报修</text>
        </view>
      </template>
      <template v-else>
        <view class="cancel-btn" @click="goBack">
          <text class="cancel-btn-text">返回</text>
        </view>
      </template>
    </view>
  </view>
</template>

<script setup>
import { ref, computed } from 'vue'
import { onLoad } from '@dcloudio/uni-app'
import { cancelMyWorkOrder, confirmMyWorkOrder, getMyWorkOrder, getMyWorkOrderLogs } from '@/api/workOrder'

const orderId = ref(null)
const order = ref({})
const logs = ref([])
const statusMap = { '0': '待接单', '1': '待到店', '2': '维修中', '3': '待取车', '4': '已完成', '5': '已取消', '6': '已爽约' }
const faultMap = { '1': '电池', '2': '轮胎', '3': '电机', '4': '刹车', '5': '车灯', '6': '其他' }
const status = computed(() => statusMap[String(order.value.repairOrder)] || '加载中')
const visibleSteps = computed(() => logs.value.map(item => ({
  title: item.action || statusMap[String(item.toStatus)] || '状态更新',
  desc: item.remark || '工单状态已更新',
  time: item.createTime ? String(item.createTime).replace('T', ' ').slice(0, 19) : '',
  done: true
})))
const infoRows = computed(() => [
  { label: '报修编号', value: order.value.workOrderNo || '—' },
  { label: '故障位置', value: order.value.locationDetail || order.value.location || order.value.stationName || '—' },
  { label: '故障类型', value: faultMap[String(order.value.faultType)] || '—' },
  { label: '报修人', value: order.value.userName || '—' },
  { label: '手机号', value: order.value.userPhone || '—' }
])
const detail = computed(() => order.value.description || '—')
const fee = computed(() => ({ visit: '0.00', labor: Number(order.value.totalAmount || 0).toFixed(2), total: Number(order.value.totalAmount || 0).toFixed(2) }))
const showFee = computed(() => ['待取车', '已完成'].includes(status.value))

const loadDetail = async () => {
  try {
    const [detailRes, logsRes] = await Promise.all([getMyWorkOrder(orderId.value), getMyWorkOrderLogs(orderId.value)])
    order.value = detailRes.data || {}
    logs.value = logsRes.data || []
  } catch (e) {
    uni.showToast({ title: e?.msg || '工单加载失败', icon: 'none' })
  }
}

onLoad((options) => {
  orderId.value = Number(options.id)
  if (!orderId.value) return uni.showToast({ title: '缺少工单ID', icon: 'none' })
  loadDetail()
})

const confirmPickup = async () => {
  try {
    await confirmMyWorkOrder(orderId.value)
    uni.showToast({ title: '工单已完成', icon: 'success' })
    await loadDetail()
  } catch (e) { uni.showToast({ title: e?.msg || '确认失败', icon: 'none' }) }
}

const goReview = () => uni.navigateTo({ url: `/pages/student/review?orderId=${orderId.value}` })

const cancelOrder = () => {
  uni.showModal({
    title: '取消报修',
    content: '确定取消该报修工单吗？',
    success: async (res) => {
      if (res.confirm) {
        try {
          await cancelMyWorkOrder(orderId.value)
          uni.showToast({ title: '已取消', icon: 'success' })
          await loadDetail()
        } catch (e) { uni.showToast({ title: e?.msg || '取消失败', icon: 'none' }) }
      }
    }
  })
}

const goBack = () => uni.navigateBack()
</script>

<style lang="scss" scoped>
.page {
  min-height: 100vh;
  padding: 12px 16px 90px;
  background-color: #F8F8F8;
}

.card {
  background-color: #FFFFFF;
  border-radius: 12px;
  padding: 16px;
  margin-bottom: 12px;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
}

.card-title {
  color: #1E2939;
  font-size: 16px;
  font-weight: 500;
  line-height: 22px;
  margin-bottom: 16px;
}

.timeline {
  display: flex;
  flex-direction: column;
}

.timeline-item {
  display: flex;
}

.timeline-left {
  width: 16px;
  display: flex;
  flex-direction: column;
  align-items: center;
  margin-right: 12px;
}

.dot {
  width: 12px;
  height: 12px;
  border-radius: 50%;
  margin-top: 4px;
  flex-shrink: 0;
}

.dot.done {
  background-color: #1677FF;
}

.dot.pending {
  background-color: #E5E7EB;
  border: 2px solid #D1D5DB;
}

.line {
  flex: 1;
  width: 2px;
  background-color: #E5E7EB;
  margin: 2px 0;
}

.timeline-body {
  flex: 1;
  padding-bottom: 20px;
  display: flex;
  flex-direction: column;
}

.timeline-item.last .timeline-body {
  padding-bottom: 0;
}

.step-title {
  font-size: 15px;
  font-weight: 500;
  line-height: 22px;
}

.step-title.done {
  color: #1E2939;
}

.step-title.pending {
  color: #9CA3AF;
}

.step-desc {
  font-size: 13px;
  line-height: 20px;
  margin-top: 2px;
}

.step-desc.done {
  color: #6B7280;
}

.step-desc.pending {
  color: #C4C9D1;
}

.step-time {
  font-size: 12px;
  line-height: 18px;
  margin-top: 2px;
}

.step-time.done {
  color: #9CA3AF;
}

.step-time.pending {
  color: #D1D5DB;
}

.info-row {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  padding: 10px 0;
  border-bottom: 1px solid #F3F4F6;
}

.info-row:last-child {
  border-bottom: none;
}

.info-row.column {
  flex-direction: column;
}

.info-label {
  color: #9CA3AF;
  font-size: 14px;
  line-height: 22px;
  flex-shrink: 0;
  width: 80px;
}

.info-value {
  color: #1E2939;
  font-size: 14px;
  line-height: 22px;
  text-align: right;
  flex: 1;
}

.info-value.desc {
  text-align: left;
  margin-top: 4px;
  color: #6B7280;
}

.fee-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 8px 0;
}

.fee-label {
  color: #6B7280;
  font-size: 14px;
}

.fee-value {
  color: #1E2939;
  font-size: 14px;
}

.fee-row.total {
  border-top: 1px solid #F3F4F6;
  margin-top: 4px;
  padding-top: 12px;
}

.fee-total {
  color: #FF7D00;
  font-size: 18px;
  font-weight: 600;
}

.bottom-space {
  height: 80px;
}

.bottom-bar {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 0;
  height: 70px;
  padding: 0 16px;
  padding-bottom: env(safe-area-inset-bottom);
  background-color: #FFFFFF;
  box-shadow: 0px -2px 10px 0px rgba(0, 0, 0, 0.04);
  display: flex;
  align-items: center;
  z-index: 50;
}

.pay-btn {
  flex: 1;
  height: 46px;
  background-color: #1677FF;
  border-radius: 23px;
  display: flex;
  justify-content: center;
  align-items: center;
}

.pay-btn-text {
  color: #FFFFFF;
  font-size: 16px;
  font-weight: 500;
}

.cancel-btn {
  flex: 1;
  height: 46px;
  background-color: #FFFFFF;
  border: 1px solid #E5E7EB;
  border-radius: 23px;
  display: flex;
  justify-content: center;
  align-items: center;
}

.cancel-btn-text {
  color: #6B7280;
  font-size: 16px;
}
</style>
