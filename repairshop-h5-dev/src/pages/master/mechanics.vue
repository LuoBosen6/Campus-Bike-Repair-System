<template>
  <view class="page">
    <PageHeader title="维修人员管理" :statusBarHeight="statusBarHeight" />

    <view class="content" :style="{ paddingTop: headerHeight + 'px' }">
      <!-- 搜索 -->
      <view class="search-bar">
        <image class="search-icon" src="/static/icons/search.svg" mode="aspectFit"></image>
        <input
          class="search-input"
          v-model="keyword"
          placeholder="搜索姓名/手机号"
          placeholder-class="search-ph"
          confirm-type="search"
        />
      </view>

      <!-- 人员列表（只读：师傅账号的增删改已收敛到管理端，本人资料在「设置」页修改） -->
      <view class="section-head">
        <text class="section-title">人员列表</text>
      </view>

      <!-- 师傅卡片 -->
      <view class="list">
        <view class="card" v-for="(m, index) in filteredList" :key="index">
          <view class="card-top">
            <view class="info-left">
              <view class="name-row">
                <text class="name">{{ m.name }}</text>
                <text class="code">{{ m.code }}</text>
              </view>
              <view class="phone-row">
                <image class="phone-icon" src="/static/icons/phone-gray.svg" mode="aspectFit"></image>
                <text class="phone">{{ m.phone }}</text>
              </view>
            </view>
            <view class="status-badge" :class="m.status === '接单中' ? 'on' : 'off'">
              <text class="status-text">{{ m.status }}</text>
            </view>
          </view>

          <view class="stats">
            <text class="stat">总单量: <text class="stat-num">{{ m.total }}</text></text>
            <text class="stat">好评率: <text class="rate">{{ m.rate }}</text></text>
          </view>
        </view>
      </view>

      <view v-if="filteredList.length === 0" class="empty">
        <text class="empty-text">未找到匹配的人员</text>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, computed } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import PageHeader from '@/components/PageHeader.vue'
import { listRepairmen } from '@/api/repairshop'

const statusBarHeight = ref(20)
const headerHeight = ref(64)
const keyword = ref('')

const list = ref([])
const loadList = async () => {
  try {
    const res = await listRepairmen({ pageNum: 1, pageSize: 100 })
    list.value = (res.rows || []).map(item => ({
      ...item, code: item.jobNumber || item.account || '—',
      status: String(item.acceptingOrders) === '1' ? '接单中' : '休息中',
      total: item.totalOrders ?? 0, rate: item.rating ? Number(item.rating).toFixed(1) : '—'
    }))
  } catch (e) { list.value = []; uni.showToast({ title: e?.msg || '人员加载失败', icon: 'none' }) }
}
onShow(loadList)

const filteredList = computed(() => {
  const kw = keyword.value.trim()
  if (!kw) return list.value
  return list.value.filter(m => m.name.includes(kw) || m.phone.includes(kw))
})


const computeHeader = () => {
  try {
    const info = uni.getSystemInfoSync()
    const sb = info.statusBarHeight || 20
    statusBarHeight.value = sb
    headerHeight.value = sb + 44
  } catch (e) {
    headerHeight.value = 64
  }
}
computeHeader()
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

.search-bar {
  display: flex;
  align-items: center;
  padding: 8px 12px;
  background-color: #FFFFFF;
  border-radius: 14px;
  margin-top: 8px;
}

.search-icon {
  width: 18px;
  height: 18px;
  margin-right: 8px;
  flex-shrink: 0;
}

.search-input {
  flex: 1;
  height: 24px;
  font-size: 14px;
  color: #1E2939;
}

.search-ph {
  color: rgba(54, 65, 83, 0.5);
}

.section-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-top: 16px;
  margin-bottom: 4px;
}

.section-title {
  color: #1E2939;
  font-size: 16px;
  font-weight: 500;
  line-height: 27px;
}

.add-link {
  flex-shrink: 0;
}

.add-link-text {
  color: #155DFC;
  font-size: 14px;
  line-height: 20px;
}

.list {
  display: flex;
  flex-direction: column;
  gap: 16px;
  margin-top: 12px;
}

.card {
  padding: 16px;
  background-color: #FFFFFF;
  border-radius: 12px;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
}

.card-top {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
}

.info-left {
  display: flex;
  flex-direction: column;
}

.name-row {
  position: relative;
  display: flex;
  align-items: baseline;
}

.name {
  color: #1E2939;
  font-size: 16px;
  font-weight: 500;
  line-height: 24px;
}

.code {
  margin-left: 6px;
  color: #6A7282;
  font-size: 12px;
  line-height: 16px;
}

.phone-row {
  display: flex;
  align-items: center;
  gap: 4px;
  margin-top: 4px;
}

.phone-icon {
  width: 12px;
  height: 12px;
}

.phone {
  color: #6A7282;
  font-size: 14px;
  line-height: 20px;
}

.status-badge {
  padding: 4px 8px;
  border-radius: 4px;
}

.status-badge.on {
  background-color: #F0FDF4;
}

.status-badge.off {
  background-color: #F3F4F6;
}

.status-text {
  font-size: 12px;
  line-height: 16px;
}

.status-badge.on .status-text {
  color: #00A63E;
}

.status-badge.off .status-text {
  color: #6A7282;
}

.stats {
  display: flex;
  gap: 16px;
  padding: 12px 0;
  border-bottom: 1px solid #F9FAFB;
}

.stat {
  color: #4A5565;
  font-size: 14px;
  line-height: 20px;
}

.stat-num {
  color: #1E2939;
  font-weight: 500;
}

.rate {
  color: #FF6900;
  font-weight: 500;
}

.actions {
  display: flex;
  justify-content: flex-end;
  gap: 12px;
  padding-top: 12px;
}

.action {
  display: flex;
  align-items: center;
  gap: 4px;
}

.action-icon {
  width: 16px;
  height: 16px;
}

.action-text {
  font-size: 14px;
  line-height: 20px;
}

.action-text.edit {
  color: #155DFC;
}

.action-text.del {
  color: #FB2C36;
}

.empty {
  margin-top: 40px;
  text-align: center;
}

.empty-text {
  color: #99A1AF;
  font-size: 13px;
}
</style>
