<template>
  <view class="page">
    <!-- 门店卡片 -->
    <view class="shop-card">
      <view class="shop-header">
        <text class="shop-name">校本部修车铺（北区店）</text>
        <view class="shop-tag">离我最近</view>
        <image class="arrow-icon" src="/static/icons/arrow-right.svg" mode="aspectFit"></image>
      </view>
      <view class="shop-row">
        <image class="shop-icon" src="/static/icons/location-blue.svg" mode="aspectFit"></image>
        <text class="shop-text">北区食堂背后小街 102号</text>
      </view>
      <view class="shop-row">
        <image class="shop-icon" src="/static/icons/clock.svg" mode="aspectFit"></image>
        <text class="shop-text">营业时间：周一至周日 08:30 - 19:00</text>
      </view>
    </view>

    <!-- 故障类型 -->
    <view class="card">
      <view class="card-title">故障类型</view>
      <view class="tag-grid">
        <view
          class="tag"
          v-for="(item, idx) in faultTypes"
          :key="idx"
          :class="{ active: faultType === item }"
          @click="faultType = item"
        >
          <text class="tag-text" :class="{ active: faultType === item }">{{ item }}</text>
        </view>
      </view>
    </view>

    <!-- 预约到店时段 -->
    <view class="card">
      <view class="card-title">预约到店时段</view>
      <view class="date-row">
        <view
          class="date-tag"
          v-for="(d, idx) in dates"
          :key="idx"
          :class="{ active: selectedDate === idx }"
          @click="selectedDate = idx"
        >
          <text class="date-tag-text" :class="{ active: selectedDate === idx }">{{ d.label }}</text>
        </view>
      </view>
      <view class="time-row">
        <view
          class="time-tag"
          v-for="(t, idx) in timeSlots"
          :key="idx"
          :class="{ active: selectedTime === idx }"
          @click="selectedTime = idx"
        >
          <text class="time-tag-text" :class="{ active: selectedTime === idx }">{{ t }}</text>
        </view>
      </view>
    </view>

    <!-- 详细描述与照片 -->
    <view class="card">
      <view class="card-title">详细描述与照片（选填）</view>
      <textarea
        class="desc-textarea"
        v-model="description"
        placeholder="如有需要，请简单描述故障情况..."
        placeholder-class="placeholder"
        maxlength="200"
      />
    </view>

    <!-- 底部占位 -->
    <view class="bottom-space"></view>

    <!-- 底部提交 -->
    <view class="bottom-bar">
      <text class="bottom-tip">定点送修免上门费</text>
      <view class="submit-btn" @click="submitBook">
        <text class="submit-btn-text">提交预约</text>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, computed } from 'vue'
import { createWorkOrder } from '@/api/workOrder'

const faultTypes = ['电池', '轮胎', '电机', '刹车', '车灯', '其他']
const faultType = ref('电池')
const description = ref('')

// 预约日期（今天/明天/后天 + 周几）
const weekDays = ['周日', '周一', '周二', '周三', '周四', '周五', '周六']
const makeDate = (offset) => {
  const d = new Date()
  d.setDate(d.getDate() + offset)
  const month = d.getMonth() + 1
  const date = d.getDate()
  const day = weekDays[d.getDay()]
  const label = offset === 0 ? `今天（${day}）` : offset === 1 ? `明天（${day}）` : `后天（${day}）`
  const value = `${d.getFullYear()}-${String(month).padStart(2, '0')}-${String(date).padStart(2, '0')}`
  return { label, full: `${month}月${date}日`, value }
}
const dates = [makeDate(0), makeDate(1), makeDate(2)]
const selectedDate = ref(0)

const timeSlots = ['上午（08:30-12:00）', '下午（13:00-17:00）', '晚间（17:00-19:00）']
const selectedTime = ref(1)
const submitting = ref(false)
const faultCode = { '电池': '1', '轮胎': '2', '电机': '3', '刹车': '4', '车灯': '5', '其他': '6' }
const timeValues = [
  { start: '08:30:00', end: '12:00:00' },
  { start: '13:00:00', end: '17:00:00' },
  { start: '17:00:00', end: '19:00:00' }
]

const submitBook = async () => {
  if (submitting.value) return
  if (!faultType.value) {
    uni.showToast({ title: '请选择故障类型', icon: 'none' })
    return
  }
  if (!description.value.trim()) {
    uni.showToast({ title: '请填写故障描述', icon: 'none' })
    return
  }
  submitting.value = true
  uni.showLoading({ title: '预约中', mask: true })
  try {
    const date = dates[selectedDate.value]
    const slot = timeValues[selectedTime.value]
    await createWorkOrder({
      type: '2',
      faultType: faultCode[faultType.value],
      title: `${faultType.value}预约维修`,
      description: description.value.trim(),
      appointmentDate: `${date.value} ${slot.start}`,
      appointmentStartTime: slot.start,
      appointmentEndTime: slot.end
    })
    uni.hideLoading()
    uni.showToast({ title: '预约成功', icon: 'success' })
    setTimeout(() => uni.redirectTo({ url: '/pages/student/orders' }), 1000)
  } catch (e) {
    uni.hideLoading()
    uni.showToast({ title: e?.msg || '预约失败', icon: 'none' })
  } finally {
    submitting.value = false
  }
}
</script>

<style lang="scss" scoped>
.page {
  min-height: 100vh;
  padding: 12px 16px 100px;
  background-color: #F8F8F8;
}

.shop-card {
  background-color: #FFFFFF;
  border-radius: 12px;
  padding: 16px;
  margin-bottom: 12px;
  border: 1px solid #1677FF;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
}

.shop-header {
  display: flex;
  align-items: center;
  margin-bottom: 10px;
}

.shop-name {
  color: #1E2939;
  font-size: 16px;
  font-weight: 500;
  line-height: 22px;
}

.shop-tag {
  margin-left: 8px;
  padding: 2px 8px;
  background-color: #F0F7FF;
  border-radius: 4px;
  color: #1677FF;
  font-size: 12px;
}

.arrow-icon {
  width: 16px;
  height: 16px;
  margin-left: auto;
  color: #9CA3AF;
}

.shop-row {
  display: flex;
  align-items: center;
  margin-top: 6px;
}

.shop-icon {
  width: 14px;
  height: 14px;
  margin-right: 6px;
  color: #9CA3AF;
  flex-shrink: 0;
}

.shop-text {
  color: #6B7280;
  font-size: 13px;
  line-height: 18px;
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

.tag-grid {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
}

.tag {
  width: calc((100% - 20px) / 3);
  height: 36px;
  display: flex;
  justify-content: center;
  align-items: center;
  border-radius: 8px;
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

.date-row {
  display: flex;
  gap: 10px;
  margin-bottom: 12px;
}

.date-tag {
  flex: 1;
  height: 36px;
  display: flex;
  justify-content: center;
  align-items: center;
  border-radius: 8px;
  border: 1px solid #E5E7EB;
  background-color: #FFFFFF;
}

.date-tag.active {
  border-color: #1677FF;
  background-color: #F0F7FF;
}

.date-tag-text {
  color: #6B7280;
  font-size: 14px;
}

.date-tag-text.active {
  color: #1677FF;
  font-weight: 500;
}

.time-row {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
}

.time-tag {
  padding: 0 14px;
  height: 36px;
  display: flex;
  justify-content: center;
  align-items: center;
  border-radius: 8px;
  border: 1px solid #E5E7EB;
  background-color: #FFFFFF;
}

.time-tag.active {
  border-color: #1677FF;
  background-color: #F0F7FF;
}

.time-tag-text {
  color: #6B7280;
  font-size: 14px;
  white-space: nowrap;
}

.time-tag-text.active {
  color: #1677FF;
  font-weight: 500;
}

.desc-textarea {
  width: 100%;
  height: 80px;
  color: #1E2939;
  font-size: 14px;
  line-height: 22px;
}

.placeholder {
  color: rgba(30, 41, 57, 0.35);
  font-size: 14px;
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
  justify-content: space-between;
  align-items: center;
  z-index: 50;
}

.bottom-tip {
  color: #6B7280;
  font-size: 14px;
}

.submit-btn {
  width: 120px;
  height: 44px;
  background-color: #1677FF;
  border-radius: 22px;
  display: flex;
  justify-content: center;
  align-items: center;
}

.submit-btn-text {
  color: #FFFFFF;
  font-size: 15px;
  font-weight: 500;
}
</style>
