<template>
  <view class="page">
    <!-- 顶部引导 -->
    <view class="intro">
      <text class="intro-title">请您对本次服务进行评价～</text>
      <view class="intro-btn" @click="submitReview">
        <text class="intro-btn-text">立即评价</text>
      </view>
    </view>

    <!-- 整体评价 -->
    <view class="card">
      <view class="card-title">整体评价</view>
      <view class="stars">
        <image
          class="star"
          v-for="i in 5"
          :key="i"
          :src="i <= score ? '/static/icons/star-filled.svg' : '/static/icons/star-empty.svg'"
          mode="aspectFit"
          @click="setScore(i)"
        />
      </view>
      <textarea
        class="review-textarea"
        v-model="content"
        placeholder="请输入您对本次服务的评价..."
        placeholder-class="placeholder"
        maxlength="200"
      />
    </view>

    <!-- 师傅满意标签 -->
    <view class="card">
      <view class="card-title">您对维修师傅还满意吗？</view>
      <view class="tag-grid">
        <view
          class="tag"
          v-for="(item, idx) in praiseTags"
          :key="idx"
          :class="{ active: selectedTags.includes(item) }"
          @click="toggleTag(item)"
        >
          <text class="tag-text" :class="{ active: selectedTags.includes(item) }">{{ item }}</text>
        </view>
      </view>
    </view>

    <!-- 鼓励语 -->
    <view class="encourage">
      <text class="encourage-text">鼓励一下维修师傅吧！</text>
    </view>

    <!-- 提交按钮 -->
    <view class="submit-btn" @click="submitReview">
      <text class="submit-btn-text">提交评价</text>
    </view>
    <view class="bottom-space"></view>
  </view>
</template>

<script setup>
import { ref } from 'vue'
import { onLoad } from '@dcloudio/uni-app'
import { submitReview as submitReviewApi } from '@/api/repairshop'

const score = ref(5)
const content = ref('')
const praiseTags = ['上门极速', '态度极好', '收费透明', '技术专业']
const selectedTags = ref(['上门极速', '态度极好'])
const orderId = ref(null)
const submitting = ref(false)

onLoad((options) => { orderId.value = Number(options.orderId) })

const setScore = (i) => {
  score.value = i
}

const toggleTag = (item) => {
  const idx = selectedTags.value.indexOf(item)
  if (idx >= 0) {
    selectedTags.value.splice(idx, 1)
  } else {
    selectedTags.value.push(item)
  }
}

const submitReview = async () => {
  if (submitting.value) return
  if (!orderId.value) return uni.showToast({ title: '缺少工单信息', icon: 'none' })
  submitting.value = true
  uni.showLoading({ title: '提交中', mask: true })
  try {
    await submitReviewApi({
      workOrderId: orderId.value,
      rating: score.value,
      tags: selectedTags.value.join(','),
      content: content.value.trim()
    })
    uni.hideLoading()
    uni.showToast({ title: '评价成功', icon: 'success' })
    setTimeout(() => uni.navigateBack(), 1000)
  } catch (e) {
    uni.hideLoading()
    uni.showToast({ title: e?.msg || '评价失败', icon: 'none' })
  } finally { submitting.value = false }
}
</script>

<style lang="scss" scoped>
.page {
  min-height: 100vh;
  padding: 12px 16px 30px;
  background-color: #F8F8F8;
}

.intro {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 4px 4px 16px;
}

.intro-title {
  color: #1E2939;
  font-size: 18px;
  font-weight: 600;
  line-height: 26px;
}

.intro-btn {
  padding: 6px 16px;
  background-color: #1677FF;
  border-radius: 18px;
}

.intro-btn-text {
  color: #FFFFFF;
  font-size: 14px;
  font-weight: 500;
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
  margin-bottom: 12px;
}

.stars {
  display: flex;
  gap: 10px;
  margin-bottom: 14px;
}

.star {
  width: 32px;
  height: 32px;
}

.review-textarea {
  width: 100%;
  height: 90px;
  color: #1E2939;
  font-size: 14px;
  line-height: 22px;
}

.placeholder {
  color: rgba(30, 41, 57, 0.35);
  font-size: 14px;
}

.tag-grid {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
}

.tag {
  height: 34px;
  padding: 0 16px;
  display: flex;
  justify-content: center;
  align-items: center;
  border-radius: 9999px;
  border: 1px solid #E5E7EB;
  background-color: #FFFFFF;
}

.tag.active {
  border-color: #1677FF;
  background-color: #F0F7FF;
}

.tag-text {
  color: #6B7280;
  font-size: 14px;
}

.tag-text.active {
  color: #1677FF;
  font-weight: 500;
}

.encourage {
  padding: 4px 4px 12px;
}

.encourage-text {
  color: #9CA3AF;
  font-size: 14px;
}

.submit-btn {
  height: 50px;
  background-color: #1677FF;
  border-radius: 14px;
  display: flex;
  justify-content: center;
  align-items: center;
  box-shadow: 0px 2px 4px -2px #BEDBFF, 0px 4px 6px -1px #BEDBFF;
}

.submit-btn-text {
  color: #FFFFFF;
  font-size: 16px;
  font-weight: 500;
}

.bottom-space {
  height: 20px;
}
</style>
