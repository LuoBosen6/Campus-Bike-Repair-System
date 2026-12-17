<template>
  <view class="page">
    <PageHeader title="配件管理" :statusBarHeight="statusBarHeight" />

    <view class="content" :style="{ paddingTop: headerHeight + 'px' }">
      <!-- 搜索 -->
      <view class="search-bar">
        <image class="search-icon" src="/static/icons/search.svg" mode="aspectFit"></image>
        <input
          class="search-input"
          v-model="keyword"
          placeholder="搜索配件名称..."
          placeholder-class="search-ph"
          confirm-type="search"
        />
      </view>

      <!-- 库存明细 + 新增入口 -->
      <view class="section-head">
        <text class="section-title">库存明细</text>
        <view class="add-link" @click="goAdd">
          <text class="add-link-text">+ 新增配件</text>
        </view>
      </view>

      <!-- 配件列表 -->
      <view class="part-list">
        <view class="part-item" v-for="(item, index) in filteredParts" :key="index">
          <view class="part-left">
            <view class="part-name-row">
              <text class="part-name">{{ item.name }}</text>
              <view v-if="item.warning" class="warning-badge">
                <text class="warning-text">库存预警</text>
              </view>
            </view>
            <text class="part-price">标准单价: ¥{{ item.price.toFixed(2) }}</text>
          </view>
          <view class="part-right">
            <text class="part-stock" :class="{ danger: item.warning }">{{ item.stock }}件</text>
            <view class="edit-btn" @click="onEdit(item)">
              <text class="edit-text">编辑</text>
            </view>
          </view>
        </view>
      </view>

      <view v-if="filteredParts.length === 0" class="empty">
        <text class="empty-text">未找到匹配的配件</text>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, computed } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import PageHeader from '@/components/PageHeader.vue'
import { listParts } from '@/api/repairshop'

const statusBarHeight = ref(20)
const headerHeight = ref(64)
const keyword = ref('')

const parts = ref([])
const loadParts = async () => {
  try {
    const res = await listParts({ pageNum: 1, pageSize: 100 })
    parts.value = (res.rows || []).map(item => ({
      ...item, name: item.partName, price: Number(item.price || 0),
      warning: Number(item.stock || 0) <= Number(item.warningThreshold || 0)
    }))
  } catch (e) { parts.value = []; uni.showToast({ title: e?.msg || '配件加载失败', icon: 'none' }) }
}
onShow(loadParts)

const filteredParts = computed(() => {
  const kw = keyword.value.trim()
  if (!kw) return parts.value
  return parts.value.filter(p => p.name.includes(kw))
})

const goAdd = () => {
  uni.navigateTo({ url: '/pages/master/add-part' })
}

const onEdit = (item) => {
  uni.navigateTo({ url: `/pages/master/add-part?id=${item.priceId}` })
}

// 计算头部高度（状态栏 + 44px 标题栏），对齐设计稿 88px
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

.part-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
  margin-top: 12px;
}

.part-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 16px;
  background-color: #FFFFFF;
  border-radius: 12px;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
}

.part-left {
  display: flex;
  flex-direction: column;
}

.part-name-row {
  display: flex;
  align-items: center;
  gap: 8px;
}

.part-name {
  color: #1E2939;
  font-size: 16px;
  font-weight: 500;
  line-height: 24px;
}

.warning-badge {
  padding: 2px 6px;
  background-color: #FFE2E2;
  border-radius: 4px;
}

.warning-text {
  color: #E7000B;
  font-size: 10px;
  line-height: 15px;
}

.part-price {
  margin-top: 4px;
  color: #6A7282;
  font-size: 14px;
  line-height: 20px;
}

.part-right {
  display: flex;
  flex-direction: column;
  align-items: flex-end;
}

.part-stock {
  color: #1E2939;
  font-size: 16px;
  font-weight: 500;
  line-height: 28px;
}

.part-stock.danger {
  color: #FB2C36;
}

.edit-btn {
  margin-top: 4px;
}

.edit-text {
  color: #155DFC;
  font-size: 12px;
  line-height: 16px;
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
