<template>
  <view class="page">
    <PageHeader title="我的评价" :statusBarHeight="statusBarHeight" />

    <view class="content" :style="{ paddingTop: headerTotal + 'px' }">
      <!-- 综合评分 -->
      <view class="score-card">
        <text class="score-num">{{ averageScore }}</text>
        <text class="score-label">我的综合评分</text>
        <view class="score-stars">
          <image
            v-for="i in 5"
            :key="i"
            class="score-star"
            :src="i <= Math.round(Number(averageScore)) ? '/static/icons/star-filled.svg' : '/static/icons/star-empty.svg'"
            mode="aspectFit"
          ></image>
        </view>
      </view>

      <!-- 评价列表 -->
      <view class="review-list">
        <view class="review-item" v-for="(item, index) in reviews" :key="index">
          <view class="review-head">
            <view class="avatar">{{ item.name.charAt(0) }}</view>
            <view class="review-meta">
              <text class="review-name">{{ item.name }}</text>
              <text class="review-date">{{ item.date }}</text>
            </view>
          </view>
          <view class="review-tags">
            <text class="review-tag" v-for="(tag, ti) in item.tags" :key="ti">{{ tag }}</text>
          </view>
          <text class="review-text">{{ item.comment }}</text>
        </view>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import PageHeader from '@/components/PageHeader.vue'
import { listMasterReviews } from '@/api/repairshop'

const statusBarHeight = ref(20)
const headerTotal = ref(64)
const reviews = ref([])
const averageScore = ref('0.0')

onMounted(async () => {
  try {
    const info = uni.getSystemInfoSync()
    statusBarHeight.value = info.statusBarHeight || 20
    headerTotal.value = statusBarHeight.value + 44
  } catch (e) {}
  try {
    const res = await listMasterReviews({ pageNum: 1, pageSize: 100 })
    const rows = res.rows || []
    reviews.value = rows.map(item => ({
      name: item.userName || '匿名用户',
      date: String(item.createTime || '').slice(0, 10),
      tags: String(item.tags || '').split(',').filter(Boolean),
      comment: item.content || '用户未填写文字评价', rating: Number(item.rating || 0)
    }))
    averageScore.value = rows.length ? (rows.reduce((sum, item) => sum + Number(item.rating || 0), 0) / rows.length).toFixed(1) : '0.0'
  } catch (e) { uni.showToast({ title: e?.msg || '评价加载失败', icon: 'none' }) }
})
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

.score-card {
  margin-top: 12px;
  background: linear-gradient(135deg, #1677FF 0%, #155DFC 100%);
  border-radius: 16px;
  padding: 24px;
  display: flex;
  flex-direction: column;
  align-items: center;
  box-shadow: 0px 4px 12px 0px rgba(22, 119, 255, 0.2);
}

.score-num {
  color: #FFFFFF;
  font-size: 44px;
  font-weight: 700;
  line-height: 1;
}

.score-label {
  color: rgba(255, 255, 255, 0.9);
  font-size: 14px;
  margin-top: 8px;
}

.score-stars {
  display: flex;
  gap: 4px;
  margin-top: 12px;
}

.score-star {
  width: 18px;
  height: 18px;
}

.review-list {
  margin-top: 12px;
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.review-item {
  background-color: #FFFFFF;
  border-radius: 12px;
  padding: 16px;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
}

.review-head {
  display: flex;
  align-items: center;
  gap: 12px;
}

.avatar {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  background-color: #E8F1FF;
  color: #1677FF;
  font-size: 17px;
  font-weight: 600;
  display: flex;
  align-items: center;
  justify-content: center;
}

.review-meta {
  display: flex;
  flex-direction: column;
  gap: 3px;
}

.review-name {
  color: #1E2939;
  font-size: 15px;
  font-weight: 600;
}

.review-date {
  color: #9CA3AF;
  font-size: 12px;
}

.review-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  margin-top: 12px;
}

.review-tag {
  background-color: #E8F1FF;
  color: #1677FF;
  font-size: 12px;
  padding: 3px 10px;
  border-radius: 4px;
}

.review-text {
  display: block;
  margin-top: 10px;
  color: #4B5563;
  font-size: 14px;
  line-height: 1.6;
}
</style>
