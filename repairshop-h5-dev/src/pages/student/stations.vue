<template>
  <view class="page">
    <PageHeader title="维修站点" :status-bar-height="statusBarHeight" />

    <!-- 占位，避免内容被固定头部遮挡 -->
    <view :style="{ height: statusBarHeight + 44 + 'px' }"></view>

    <!-- 筛选区 -->
    <view class="filters">
      <view class="filter-item" @click="onSortTap">
        <text class="filter-text">{{ sortLabel }}</text>
        <image class="filter-icon" src="/static/icons/chevron-down.svg" mode="aspectFit"></image>
      </view>
      <view class="filter-item" @click="onStatusTap">
        <text class="filter-text">{{ statusLabel }}</text>
        <image class="filter-icon" src="/static/icons/chevron-down.svg" mode="aspectFit"></image>
      </view>
    </view>

    <!-- 维修站列表 -->
    <view class="list">
      <view
        v-for="(item, idx) in displayStations"
        :key="idx"
        class="card"
        @click="goDetail(item)"
      >
        <view class="card-top">
          <view class="card-title-wrap">
            <text class="card-title">{{ item.name }}</text>
            <view
              class="status-badge"
              :class="item.status === '营业中' ? 'badge-open' : 'badge-closed'"
            >
              <text
                class="status-text"
                :class="item.status === '营业中' ? 'text-open' : 'text-closed'"
              >{{ item.status }}</text>
            </view>
          </view>
          <text class="distance">{{ item.distance }}</text>
        </view>

        <view class="card-rating">
          <image class="star-icon" src="/static/icons/star.svg" mode="aspectFit"></image>
          <text class="rating-text">{{ item.rating }} ({{ item.reviews }}条评价)</text>
        </view>

        <view class="card-hours">
          <text class="hours-text">营业时间: {{ item.hours }}</text>
        </view>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import PageHeader from '@/components/PageHeader.vue'
import { listStations } from '@/api/repairshop'

const statusBarHeight = ref(20)

const stations = reactive([])

const sortLabel = ref('按距离最近')
const statusLabel = ref('全部营业状态')

onMounted(() => {
  const info = uni.getSystemInfoSync()
  statusBarHeight.value = info.statusBarHeight || 20
  loadStations()
})

const loadStations = async () => {
  try {
    const res = await listStations({ pageNum: 1, pageSize: 100 })
    stations.splice(0, stations.length, ...(res.rows || []).map(item => ({
      ...item,
      name: item.stationName,
      status: String(item.status) === '0' ? '营业中' : '休息中',
      distance: '—',
      rating: Number(item.rating || 0),
      reviews: Number(item.reviews || 0),
      hours: `${item.openTime || '—'} - ${item.closeTime || '—'}`
    })))
  } catch (e) {
    stations.splice(0)
    uni.showToast({ title: e?.msg || '站点加载失败', icon: 'none' })
  }
}

const onSortTap = () => {
  uni.showActionSheet({
    itemList: ['按距离最近', '按评分最高'],
    success: (res) => {
      sortLabel.value = ['按距离最近', '按评分最高'][res.tapIndex]
    }
  })
}
const onStatusTap = () => {
  uni.showActionSheet({
    itemList: ['全部营业状态', '仅看营业中', '仅看休息中'],
    success: (res) => {
      statusLabel.value = ['全部营业状态', '仅看营业中', '仅看休息中'][res.tapIndex]
    }
  })
}

const parseDistance = (d) => {
  if (!d || d === '—') return Number.MAX_SAFE_INTEGER
  if (d.includes('km')) return parseFloat(d) * 1000
  return parseFloat(d) // m
}

const displayStations = computed(() => {
  let list = stations.filter((s) => {
    if (statusLabel.value === '仅看营业中') return s.status === '营业中'
    if (statusLabel.value === '仅看休息中') return s.status === '休息中'
    return true
  })
  if (sortLabel.value === '按距离最近') {
    list = [...list].sort((a, b) => parseDistance(a.distance) - parseDistance(b.distance))
  } else {
    list = [...list].sort((a, b) => b.rating - a.rating)
  }
  return list
})

const goDetail = (item) => {
  const phone = item.dutyPhone
  if (!phone) return uni.showToast({ title: '该站点暂无值班电话', icon: 'none' })
  uni.makePhoneCall({ phoneNumber: phone })
}
</script>

<style lang="scss" scoped>
.page {
  min-height: 100vh;
  background-color: #F8F8F8;
  padding-bottom: 30px;
}

.filters {
  display: flex;
  gap: 12px;
  padding: 12px 16px;
}
.filter-item {
  flex: 1;
  display: flex;
  align-items: center;
  justify-content: space-between;
  background-color: #FFFFFF;
  border-radius: 6px;
  padding: 10px 12px;
}
.filter-text {
  color: #374151;
  font-size: 14px;
  line-height: 20px;
}
.filter-icon {
  width: 16px;
  height: 16px;
}

.list {
  display: flex;
  flex-direction: column;
  gap: 16px;
  padding: 0 16px 96px;
}

.card {
  background-color: #FFFFFF;
  border-radius: 12px;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
  padding: 16px;
  display: flex;
  flex-direction: column;
  gap: 8px;
}
.card-top {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
}
.card-title-wrap {
  display: flex;
  align-items: center;
  gap: 8px;
}
.card-title {
  color: #1F2937;
  font-size: 16px;
  font-weight: 500;
  line-height: 25.5px;
}
.status-badge {
  padding: 2px 6px;
  border-radius: 2px;
}
.badge-open {
  background-color: rgba(22, 119, 255, 0.1);
}
.badge-closed {
  background-color: #F3F4F6;
}
.status-text {
  font-size: 10px;
  line-height: 15px;
}
.text-open {
  color: #1677FF;
}
.text-closed {
  color: #6B7280;
}
.distance {
  flex-shrink: 0;
  color: #1677FF;
  font-size: 14px;
  font-weight: 500;
  line-height: 20px;
}

.card-rating {
  display: flex;
  align-items: center;
}
.star-icon {
  width: 16.38px;
  height: 12px;
  margin-right: 4px;
}
.rating-text {
  color: #4B5563;
  font-size: 14px;
  line-height: 20px;
}

.card-hours {
  display: flex;
}
.hours-text {
  color: #6B7280;
  font-size: 14px;
  line-height: 19.5px;
}
</style>
