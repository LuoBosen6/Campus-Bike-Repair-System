<template>
  <view class="page">
    <PageHeader title="工单调度" />

    <!-- 顶部 tabs -->
    <view class="tabs">
      <view
        v-for="tab in tabs"
        :key="tab"
        class="tab"
        :class="{ active: activeTab === tab }"
        @click="activeTab = tab"
      >
        <text class="tab-text" :class="{ active: activeTab === tab }">{{ tab }}</text>
        <view v-if="activeTab === tab" class="tab-line"></view>
      </view>
    </view>

    <view class="content">
      <view class="list">
        <view
          class="card"
          v-for="order in filteredOrders"
          :key="order.id"
          @click="openDetail(order)"
        >
          <view class="card-top">
            <view class="time">
              <image class="ico-sm" src="/static/icons/clock.svg" mode="aspectFit"></image>
              <text class="time-text">{{ order.time }}</text>
            </view>
            <text class="status" :style="{ color: statusColor(order.status) }">{{ order.status }}</text>
          </view>

          <view class="card-mid">
            <text class="title">{{ order.title }}</text>
            <view class="loc" v-if="order.bookTime">
              <image class="ico-sm blue" src="/static/icons/calendar.svg" mode="aspectFit"></image>
              <text class="book-text">预约时间：{{ order.bookTime }}</text>
            </view>
            <view class="loc" v-else>
              <image class="ico-sm" src="/static/icons/location.svg" mode="aspectFit"></image>
              <text class="loc-text">{{ order.location }}</text>
            </view>
            <view class="contact">
              <image class="ico" src="/static/icons/user.svg" mode="aspectFit"></image>
              <text class="contact-text">{{ order.contact }}</text>
              <text class="divider">|</text>
              <image class="ico" src="/static/icons/phone.svg" mode="aspectFit"></image>
              <text class="contact-text">{{ order.phone }}</text>
            </view>
          </view>

          <view class="card-bottom">
            <view class="source" :class="sourceClass(order.source)">
              <text class="source-text">{{ order.source }}</text>
            </view>
            <view class="actions" @click.stop>
              <view
                v-for="(btn, i) in getActions(order)"
                :key="i"
                class="btn"
                :class="btn.type"
                @click="handleAction(btn.action, order)"
              >
                <text class="btn-text" :class="btn.type">{{ btn.text }}</text>
              </view>
            </view>
          </view>
        </view>

        <view class="empty" v-if="filteredOrders.length === 0">
          <text class="empty-text">暂无「{{ activeTab }}」工单</text>
        </view>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, computed } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import PageHeader from '@/components/PageHeader.vue'
import { acceptWorkOrder, arriveWorkOrder, listMasterWorkOrders } from '@/api/workOrder'

const tabs = ['待接单', '待到店', '维修中', '已完成']
const activeTab = ref('待接单')

const orders = ref([])
const statusMap = { '0': '待接单', '1': '待到店', '2': '维修中', '3': '待取车', '4': '已完成', '5': '已取消', '6': '已爽约' }
const typeMap = { '1': '在线报修', '2': '预约维修', '3': '紧急救援' }
const normalize = (item) => ({
  ...item,
  time: item.createTime ? String(item.createTime).replace('T', ' ').slice(0, 16) : '',
  status: statusMap[String(item.repairOrder)] || '未知状态',
  source: typeMap[String(item.type)] || '未知类型',
  location: item.locationDetail || item.location || item.stationName || '未填写位置',
  contact: item.userName || '用户',
  phone: item.userPhone || '—',
  bookTime: item.appointmentDate ? String(item.appointmentDate).replace('T', ' ').slice(0, 16) : ''
})

const loadOrders = async () => {
  try {
    const [pending, mine] = await Promise.all([
      listMasterWorkOrders({ available: true, repairOrder: '0', pageNum: 1, pageSize: 100 }),
      listMasterWorkOrders({ pageNum: 1, pageSize: 100 })
    ])
    const merged = [...(pending.rows || []), ...(mine.rows || [])]
    orders.value = Array.from(new Map(merged.map(item => [item.id, item])).values()).map(normalize)
  } catch (e) {
    orders.value = []
    uni.showToast({ title: e?.msg || '工单加载失败', icon: 'none' })
  }
}
onShow(loadOrders)

const filteredOrders = computed(() => orders.value.filter(o => o.status === activeTab.value))

const statusColor = (s) => {
  if (s === '待接单') return '#FB2C36'
  if (s === '已完成') return '#6A7282'
  return '#1677FF'
}

const sourceClass = (s) => {
  if (s === '紧急救援') return 'src-emergency'
  if (s === '预约维修') return 'src-book'
  return 'src-repair'
}

const getActions = (order) => {
  if (order.status === '待接单') {
    return [{ text: order.source === '预约维修' ? '确认预约' : '接单', type: 'primary', action: 'accept' }]
  }
  if (order.status === '待到店') {
    return [{ text: '确认已到店', type: 'primary', action: 'arrived' }]
  }
  if (order.status === '维修中') {
    return [{ text: '核算费用', type: 'primary', action: 'calc' }]
  }
  return []
}

const handleAction = async (action, order) => {
  try {
    if (action === 'accept') {
      await acceptWorkOrder(order.id)
      activeTab.value = '待到店'
      uni.showToast({ title: '接单成功', icon: 'success' })
    } else if (action === 'arrived') {
      await arriveWorkOrder(order.id)
      activeTab.value = '维修中'
      uni.showToast({ title: '已开始维修', icon: 'success' })
    } else if (action === 'calc') {
      return uni.navigateTo({ url: `/pages/master/order-detail?id=${order.id}` })
    }
    await loadOrders()
  } catch (e) {
    uni.showToast({ title: e?.msg || '操作失败', icon: 'none' })
  }
}

const openDetail = (order) => {
  if (order.status === '维修中') {
    uni.navigateTo({ url: `/pages/master/order-detail?id=${order.id}` })
  } else {
    uni.showToast({ title: '仅维修中工单可查看详情', icon: 'none' })
  }
}
</script>

<style lang="scss" scoped>
.page {
  min-height: 100vh;
  background-color: #F8F8F8;
}

.tabs {
  position: fixed;
  top: 64px;
  left: 0;
  right: 0;
  height: 42px;
  z-index: 99;
  background-color: #FFFFFF;
  display: flex;
  border-bottom: 1px solid #F0F0F0;
}
.tab {
  flex: 1;
  height: 42px;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  position: relative;
}
.tab-text {
  font-size: 14px;
  color: #6A7282;
  line-height: 20px;
}
.tab-text.active {
  color: #1677FF;
  font-weight: 500;
}
.tab-line {
  position: absolute;
  bottom: 0;
  width: 24px;
  height: 3px;
  border-radius: 2px;
  background-color: #1677FF;
}

.content {
  padding: 122px 16px 30px;
}
.list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.card {
  background-color: #FFFFFF;
  border-radius: 12px;
  padding: 16px;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.05);
}

.card-top {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-bottom: 8px;
  border-bottom: 1px solid #F9FAFB;
}
.time {
  display: flex;
  align-items: center;
  gap: 4px;
}
.ico-sm {
  width: 12px;
  height: 12px;
}
.ico-sm.blue {
  width: 16px;
  height: 16px;
}
.time-text {
  color: #6A7282;
  font-size: 12px;
  line-height: 16px;
}
.status {
  font-size: 14px;
  line-height: 20px;
}

.card-mid {
  padding: 8px 0 4px;
}
.title {
  color: #1E2939;
  font-size: 16px;
  font-weight: 500;
  line-height: 28px;
}
.loc {
  display: flex;
  align-items: center;
  gap: 4px;
  padding-top: 6px;
}
.loc-text {
  color: #6A7282;
  font-size: 12px;
  line-height: 16px;
}
.book-text {
  color: #155DFC;
  font-size: 14px;
  font-weight: 500;
  line-height: 20px;
}
.contact {
  display: flex;
  align-items: center;
  gap: 8px;
  padding-top: 8px;
}
.ico {
  width: 16px;
  height: 16px;
}
.contact-text {
  color: #4A5565;
  font-size: 14px;
  line-height: 20px;
}
.divider {
  color: #D1D5DC;
  font-size: 14px;
}

.card-bottom {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-top: 12px;
  margin-top: 8px;
  border-top: 1px solid #F9FAFB;
}
.source {
  height: 24px;
  padding: 0 8px;
  border-radius: 4px;
  display: flex;
  align-items: center;
  justify-content: center;
}
.source-text {
  font-size: 12px;
  line-height: 16px;
}
.src-repair {
  background-color: rgba(22, 119, 255, 0.1);
}
.src-repair .source-text {
  color: #1677FF;
}
.src-emergency {
  background-color: rgba(251, 44, 54, 0.1);
}
.src-emergency .source-text {
  color: #FB2C36;
}
.src-book {
  background-color: rgba(255, 141, 26, 0.1);
}
.src-book .source-text {
  color: #FF8D1A;
}

.actions {
  display: flex;
  align-items: center;
  gap: 12px;
}
.btn {
  height: 34px;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 0 16px;
  border-radius: 9999px;
}
.btn.secondary {
  border: 1px solid #E5E7EB;
}
.btn.primary {
  background-color: #1677FF;
  padding: 0 24px;
  box-shadow: 0px 1px 2px -1px rgba(0, 0, 0, 0.1), 0px 1px 3px 0px rgba(0, 0, 0, 0.1);
}
.btn-text {
  font-size: 14px;
  line-height: 20px;
}
.btn-text.secondary {
  color: #4A5565;
}
.btn-text.primary {
  color: #FFFFFF;
}

.empty {
  padding: 60px 0;
  display: flex;
  justify-content: center;
}
.empty-text {
  color: #9CA3AF;
  font-size: 14px;
}
</style>
