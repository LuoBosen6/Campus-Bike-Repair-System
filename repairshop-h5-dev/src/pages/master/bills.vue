<template>
  <view class="page">
    <PageHeader title="账单明细" :statusBarHeight="statusBarHeight" />

    <view class="content" :style="{ paddingTop: headerTotal + 'px' }">
      <!-- 收入统计卡 -->
      <view class="total-card">
        <text class="total-label">本月收入 (元)</text>
        <text class="total-amount">¥ {{ monthIncome }}</text>
        <view class="total-sub">
          <view class="sub-item">
            <text class="sub-value">{{ todayCount }} 单</text>
            <text class="sub-label">今日单量</text>
          </view>
          <view class="sub-divider"></view>
          <view class="sub-item">
            <text class="sub-value">¥ {{ todayIncome }}</text>
            <text class="sub-label">今日收入</text>
          </view>
        </view>
      </view>

      <!-- 账户明细 -->
      <view class="detail-section">
        <view class="detail-header">
          <text class="detail-title">账户明细</text>
          <view class="date-picker" @click="pickDate">
            <text class="date-text">{{ currentMonth }}</text>
            <image class="date-icon" src="/static/icons/chevron-down.svg" mode="aspectFit"></image>
          </view>
        </view>

        <view class="detail-list">
          <view class="detail-item" v-for="(item, index) in bills" :key="index">
            <view class="detail-left">
              <text class="detail-date">{{ item.date }}</text>
              <text class="detail-title2">{{ item.title }}</text>
            </view>
            <view class="detail-right">
              <text class="detail-amount">+¥{{ item.amount }}</text>
              <text class="detail-status">{{ item.status }}</text>
            </view>
          </view>
        </view>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import PageHeader from '@/components/PageHeader.vue'
import { listMasterBills, getMasterBillsSummary } from '@/api/repairshop'

const statusBarHeight = ref(20)
const headerTotal = ref(64)
const currentMonth = ref('10月')
const monthIncome = ref('0.00')
const todayCount = ref(0)
const todayIncome = ref('0.00')
const bills = ref([])

onMounted(async () => {
  try {
    const info = uni.getSystemInfoSync()
    statusBarHeight.value = info.statusBarHeight || 20
    headerTotal.value = statusBarHeight.value + 44
  } catch (e) {}
  const now = new Date()
  currentMonth.value = `${now.getMonth() + 1}月`
  // 本地日期（toISOString 是 UTC，会错日，H-09）
  const today = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, '0')}-${String(now.getDate()).padStart(2, '0')}`
  const startDate = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, '0')}-01`
  try {
    // 统计走服务端全量聚合，明细仍分页展示，避免只统计前 100 条（H-03）
    const summaryRes = await getMasterBillsSummary({ startDate, endDate: today })
    const summary = summaryRes.data || {}
    monthIncome.value = Number(summary.monthIncome || 0).toFixed(2)
    todayIncome.value = Number(summary.todayIncome || 0).toFixed(2)
    todayCount.value = Number(summary.todayCount || 0)
  } catch (e) { /* 统计接口失败时明细仍可用 */ }
  try {
    const res = await listMasterBills({ startDate, pageNum: 1, pageSize: 100 })
    const rows = res.rows || []
    if ((res.total || 0) > rows.length) {
      uni.showToast({ title: `明细仅展示最近 ${rows.length} 条（共 ${res.total} 条）`, icon: 'none' })
    }
    bills.value = rows.map(row => ({
      date: String(row.time || '').slice(5, 10).replace('-', '月') + '日',
      title: `${row.orderId || ''} 维修结算`, amount: Number(row.amount || 0).toFixed(2), status: row.status || '已入账'
    }))
  } catch (e) { uni.showToast({ title: e?.msg || '账单加载失败', icon: 'none' }) }
})

const pickDate = () => {
  uni.showToast({ title: '当前展示本月已完成工单', icon: 'none' })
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
  padding-bottom: 30px;
}

.total-card {
  margin-top: 12px;
  background: linear-gradient(135deg, #1677FF 0%, #155DFC 100%);
  border-radius: 16px;
  padding: 24px;
  display: flex;
  flex-direction: column;
  align-items: center;
  box-shadow: 0px 4px 12px 0px rgba(22, 119, 255, 0.2);
}

.total-label {
  color: rgba(255, 255, 255, 0.85);
  font-size: 14px;
}

.total-amount {
  color: #FFFFFF;
  font-size: 32px;
  font-weight: 700;
  margin-top: 6px;
}

.total-sub {
  display: flex;
  align-items: center;
  margin-top: 18px;
  width: 100%;
}

.sub-item {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 4px;
}

.sub-value {
  color: #FFFFFF;
  font-size: 16px;
  font-weight: 600;
}

.sub-label {
  color: rgba(255, 255, 255, 0.8);
  font-size: 12px;
}

.sub-divider {
  width: 1px;
  height: 28px;
  background-color: rgba(255, 255, 255, 0.25);
}

.detail-section {
  margin-top: 16px;
}

.detail-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 10px;
}

.detail-title {
  color: #1E2939;
  font-size: 16px;
  font-weight: 600;
}

.date-picker {
  display: flex;
  align-items: center;
  gap: 4px;
  background-color: #FFFFFF;
  border-radius: 14px;
  padding: 5px 12px;
  box-shadow: 0px 1px 6px 0px rgba(0, 0, 0, 0.05);
}

.date-text {
  color: #374151;
  font-size: 13px;
}

.date-icon {
  width: 14px;
  height: 14px;
}

.detail-list {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.detail-item {
  background-color: #FFFFFF;
  border-radius: 12px;
  padding: 14px 16px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
}

.detail-left {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.detail-date {
  color: #1E2939;
  font-size: 15px;
  font-weight: 500;
}

.detail-title2 {
  color: #9CA3AF;
  font-size: 12px;
}

.detail-right {
  display: flex;
  flex-direction: column;
  align-items: flex-end;
  gap: 4px;
}

.detail-amount {
  color: #FB2C36;
  font-size: 16px;
  font-weight: 600;
}

.detail-status {
  color: #10B981;
  font-size: 12px;
}
</style>
