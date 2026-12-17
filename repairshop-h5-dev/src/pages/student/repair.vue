<template>
  <view class="page">
    <!-- 故障位置 -->
    <view class="card">
      <view class="card-title">故障位置</view>
      <view class="location-row" @click="chooseLocation">
        <image class="location-icon" src="/static/icons/location-blue.svg" mode="aspectFit"></image>
        <text class="location-text">{{ location || '南区 5号宿舍楼下停车棚' }}</text>
        <image class="arrow-icon" src="/static/icons/arrow-right.svg" mode="aspectFit"></image>
      </view>
      <input
        class="location-input"
        v-model="locationDetail"
        placeholder="补充详细位置描述"
        placeholder-class="placeholder"
      />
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

    <!-- 详细描述与照片 -->
    <view class="card">
      <view class="card-title">详细描述与照片</view>
      <textarea
        class="desc-textarea"
        v-model="description"
        placeholder="请描述具体故障情况..."
        placeholder-class="placeholder"
        maxlength="200"
      />
      <view class="upload-box" @click="chooseImage">
        <image class="camera-icon" src="/static/icons/camera.svg" mode="aspectFit"></image>
        <text class="upload-text">上传照片</text>
      </view>
      <view class="image-list" v-if="images.length">
        <image
          class="preview-img"
          v-for="(img, idx) in images"
          :key="idx"
          :src="img"
          mode="aspectFill"
          @click="previewImage(idx)"
        ></image>
      </view>
    </view>

    <!-- 底部占位，避免被 fixed bar 遮挡 -->
    <view class="bottom-space"></view>

    <!-- 底部费用与提交 -->
    <view class="bottom-bar">
      <view class="fee-box">
        <text class="fee-label">预估上门费</text>
        <text class="fee-value">¥ {{ fee }}</text>
      </view>
      <view class="submit-btn" @click="submitRepair">
        <text class="submit-btn-text">提交工单</text>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref } from 'vue'
import { createWorkOrder } from '@/api/workOrder'
import { uploadFiles } from '@/utils/upload'

const faultTypes = ['电池', '轮胎', '电机', '刹车', '车灯', '其他']
const faultType = ref('轮胎')
const location = ref('')
const locationDetail = ref('')
const description = ref('')
const images = ref([])
const fee = ref('10.00')
const lng = ref(null)
const lat = ref(null)
const submitting = ref(false)

const faultCode = { '电池': '1', '轮胎': '2', '电机': '3', '刹车': '4', '车灯': '5', '其他': '6' }

const chooseLocation = () => {
  uni.chooseLocation({
    success: (res) => {
      location.value = res.name || res.address || '南区 5号宿舍楼下停车棚'
      lng.value = res.longitude
      lat.value = res.latitude
    },
    fail: () => {
      location.value = '南区 5号宿舍楼下停车棚'
    }
  })
}

const chooseImage = () => {
  if (images.value.length >= 3) {
    uni.showToast({ title: '最多上传3张', icon: 'none' })
    return
  }
  uni.chooseImage({
    count: 3 - images.value.length,
    success: (res) => {
      images.value = [...images.value, ...res.tempFilePaths]
    }
  })
}

const previewImage = (idx) => {
  uni.previewImage({
    current: images.value[idx],
    urls: images.value
  })
}

const submitRepair = async () => {
  if (submitting.value) return
  if (!location.value && !locationDetail.value) {
    uni.showToast({ title: '请选择故障位置', icon: 'none' })
    return
  }
  if (!faultType.value) {
    uni.showToast({ title: '请选择故障类型', icon: 'none' })
    return
  }
  if (!description.value.trim()) {
    uni.showToast({ title: '请填写故障描述', icon: 'none' })
    return
  }
  submitting.value = true
  uni.showLoading({ title: '提交中', mask: true })
  try {
    const urls = await uploadFiles(images.value)
    await createWorkOrder({
      type: '1',
      faultType: faultCode[faultType.value],
      title: `${faultType.value}故障`,
      description: description.value.trim(),
      location: location.value,
      locationDetail: locationDetail.value.trim(),
      lng: lng.value,
      lat: lat.value,
      img: urls.join(',')
    })
    uni.hideLoading()
    uni.showToast({ title: '提交成功', icon: 'success' })
    setTimeout(() => {
      uni.redirectTo({ url: '/pages/student/orders' })
    }, 1000)
  } catch (e) {
    uni.hideLoading()
    uni.showToast({ title: e?.msg || '提交失败', icon: 'none' })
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

.location-row {
  display: flex;
  align-items: center;
  padding-bottom: 12px;
  border-bottom: 1px solid #F3F4F6;
}

.location-icon {
  width: 16px;
  height: 16px;
  margin-right: 6px;
  flex-shrink: 0;
}

.location-text {
  flex: 1;
  color: #1E2939;
  font-size: 15px;
  font-weight: 500;
  line-height: 22px;
}

.arrow-icon {
  width: 16px;
  height: 16px;
  color: #9CA3AF;
  flex-shrink: 0;
}

.location-input {
  margin-top: 12px;
  height: 22px;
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

.desc-textarea {
  width: 100%;
  height: 90px;
  color: #1E2939;
  font-size: 14px;
  line-height: 22px;
}

.upload-box {
  margin-top: 12px;
  width: 90px;
  height: 90px;
  border-radius: 8px;
  border: 1px dashed #D1D5DB;
  background-color: #FAFAFA;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
}

.camera-icon {
  width: 28px;
  height: 28px;
  color: #9CA3AF;
}

.upload-text {
  margin-top: 4px;
  color: #9CA3AF;
  font-size: 12px;
}

.image-list {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
  margin-top: 12px;
}

.preview-img {
  width: 90px;
  height: 90px;
  border-radius: 8px;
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

.fee-box {
  display: flex;
  align-items: baseline;
}

.fee-label {
  color: #6B7280;
  font-size: 14px;
  margin-right: 6px;
}

.fee-value {
  color: #FF7D00;
  font-size: 20px;
  font-weight: 600;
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
