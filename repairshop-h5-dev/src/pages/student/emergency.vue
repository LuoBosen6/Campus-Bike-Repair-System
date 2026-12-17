<template>
  <view class="page">
    <!-- 地图背景区 -->
    <view class="map-area">
      <view class="map-bg">
        <view class="map-road road-1"></view>
        <view class="map-road road-2"></view>
        <view class="map-road road-3"></view>
        <view class="map-road road-4"></view>
        <view class="map-park"></view>
        <view class="map-water"></view>
      </view>
      <view class="location-marker">
        <view class="location-label">当前位置</view>
        <image class="marker-icon" src="/static/icons/location-red.svg" mode="aspectFit"></image>
      </view>
    </view>

    <!-- 表单卡片 -->
    <view class="form-card">
      <view class="form-title">发起紧急救援</view>

      <view class="form-section">
        <view class="section-label">当前定位</view>
        <view class="address-row">
          <image class="address-icon" src="/static/icons/location-blue.svg" mode="aspectFit"></image>
          <text class="address-text">{{ location }}</text>
          <text class="relocation" @click="reLocate">重新定位</text>
        </view>
      </view>

      <view class="form-section">
        <view class="section-label">救援场景</view>
        <view class="tag-grid">
          <view
            class="tag"
            v-for="(item, idx) in scenes"
            :key="idx"
            :class="{ active: scene === item }"
            @click="scene = item"
          >
            <text class="tag-text" :class="{ active: scene === item }">{{ item }}</text>
          </view>
        </view>
      </view>

      <view class="form-section no-border">
        <view class="section-label">联系电话</view>
        <view class="phone-row">
          <image class="phone-icon" src="/static/icons/phone-gray.svg" mode="aspectFit"></image>
          <input
            class="phone-input"
            type="number"
            v-model="contact"
            placeholder="请输入联系电话"
            placeholder-class="placeholder"
            maxlength="11"
          />
        </view>
      </view>
    </view>

    <!-- 呼叫按钮 -->
    <view class="rescue-btn" @click="submitEmergency">
      <image class="warning-icon" src="/static/icons/warning.svg" mode="aspectFit"></image>
      <text class="rescue-btn-text">呼叫救援</text>
    </view>

    <!-- 底部占位 -->
    <view class="bottom-space"></view>
  </view>
</template>

<script setup>
import { ref } from 'vue'
import { createWorkOrder } from '@/api/workOrder'
import { getUserInfo } from '@/utils/auth'

const scenes = ['半路没电', '轮胎爆胎', '车辆异响', '刹车失灵', '钥匙丢失', '其他问题']
const scene = ref('轮胎爆胎')
const location = ref('松江区文汇路102号（靠近二期食堂）')
const contact = ref(getUserInfo()?.phone || '')
const lng = ref(null)
const lat = ref(null)
const submitting = ref(false)
const faultCode = { '半路没电': '1', '轮胎爆胎': '2', '车辆异响': '6', '刹车失灵': '4', '钥匙丢失': '6', '其他问题': '6' }

const reLocate = () => {
  uni.chooseLocation({
    success: (res) => {
      location.value = res.name || res.address || '松江区文汇路102号（靠近二期食堂）'
      lng.value = res.longitude
      lat.value = res.latitude
    },
    fail: () => {
      uni.showToast({ title: '定位失败，请重试', icon: 'none' })
    }
  })
}

const submitEmergency = () => {
  if (submitting.value) return
  if (!contact.value || contact.value.length < 11) {
    uni.showToast({ title: '请输入正确的联系电话', icon: 'none' })
    return
  }
  uni.showModal({
    title: '确认发起紧急救援？',
    content: '发起后师傅将收到您的救援请求，并尽快赶到现场',
    confirmColor: '#FB2C36',
    success: async (res) => {
      if (res.confirm) {
        submitting.value = true
        uni.showLoading({ title: '发送中', mask: true })
        try {
          await createWorkOrder({
            type: '3',
            faultType: faultCode[scene.value],
            title: scene.value,
            description: `${scene.value}，联系电话：${contact.value}`,
            location: location.value,
            lng: lng.value,
            lat: lat.value
          })
          uni.hideLoading()
          uni.showToast({ title: '救援请求已发送', icon: 'success' })
          setTimeout(() => uni.redirectTo({ url: '/pages/student/orders' }), 1000)
        } catch (e) {
          uni.hideLoading()
          uni.showToast({ title: e?.msg || '发送失败', icon: 'none' })
        } finally {
          submitting.value = false
        }
      }
    }
  })
}
</script>

<style lang="scss" scoped>
.page {
  min-height: 100vh;
  background-color: #F8F8F8;
}

.map-area {
  position: relative;
  width: 100%;
  height: 340px;
  overflow: hidden;
}

.map-bg {
  position: absolute;
  inset: 0;
  background-color: #FDF6EC;
  background-image:
    radial-gradient(circle at 72% 28%, rgba(134, 202, 129, 0.22) 0%, rgba(134, 202, 129, 0.22) 18%, transparent 18%),
    radial-gradient(circle at 22% 62%, rgba(186, 218, 245, 0.35) 0%, rgba(186, 218, 245, 0.35) 14%, transparent 14%);
}

.map-road {
  position: absolute;
  background-color: #FFFFFF;
  opacity: 0.8;
}

.road-1 {
  left: 0;
  right: 0;
  top: 35%;
  height: 18px;
  transform: rotate(-6deg);
}

.road-2 {
  left: 25%;
  top: 0;
  bottom: 0;
  width: 16px;
  transform: rotate(8deg);
}

.road-3 {
  left: 0;
  right: 0;
  top: 70%;
  height: 12px;
  transform: rotate(4deg);
  opacity: 0.6;
}

.road-4 {
  left: 65%;
  top: 0;
  bottom: 0;
  width: 12px;
  transform: rotate(-10deg);
  opacity: 0.6;
}

.map-park {
  position: absolute;
  left: 8%;
  top: 55%;
  width: 80px;
  height: 70px;
  background-color: rgba(134, 202, 129, 0.25);
  border-radius: 50%;
}

.map-water {
  position: absolute;
  right: 12%;
  top: 15%;
  width: 60px;
  height: 60px;
  background-color: rgba(186, 218, 245, 0.45);
  border-radius: 50%;
}

.location-marker {
  position: absolute;
  left: 50%;
  top: 46%;
  transform: translate(-50%, -50%);
  display: flex;
  flex-direction: column;
  align-items: center;
}

.location-label {
  padding: 6px 12px;
  background-color: #1E2939;
  border-radius: 10px;
  color: #FFFFFF;
  font-size: 12px;
  font-weight: 500;
  line-height: 16px;
  box-shadow: 0px 2px 4px -2px rgba(0, 0, 0, 0.1), 0px 4px 6px -1px rgba(0, 0, 0, 0.1);
}

.marker-icon {
  width: 32px;
  height: 32px;
  margin-top: 4px;
}

.form-card {
  position: relative;
  margin: -40px 16px 0;
  padding: 20px 16px 16px;
  background-color: #FFFFFF;
  border-radius: 16px;
  box-shadow: 0px 4px 20px 0px rgba(0, 0, 0, 0.06);
  z-index: 10;
}

.form-title {
  color: #1E2939;
  font-size: 18px;
  font-weight: 600;
  line-height: 26px;
  margin-bottom: 16px;
}

.form-section {
  padding-bottom: 16px;
  margin-bottom: 16px;
  border-bottom: 1px solid #F3F4F6;
}

.form-section.no-border {
  border-bottom: none;
  margin-bottom: 0;
  padding-bottom: 0;
}

.section-label {
  color: #1E2939;
  font-size: 14px;
  font-weight: 500;
  line-height: 20px;
  margin-bottom: 12px;
}

.address-row {
  display: flex;
  align-items: center;
}

.address-icon {
  width: 16px;
  height: 16px;
  margin-right: 6px;
  flex-shrink: 0;
}

.address-text {
  flex: 1;
  color: #1E2939;
  font-size: 14px;
  line-height: 20px;
}

.relocation {
  color: #1677FF;
  font-size: 14px;
  flex-shrink: 0;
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

.phone-row {
  display: flex;
  align-items: center;
}

.phone-icon {
  width: 16px;
  height: 16px;
  margin-right: 6px;
  flex-shrink: 0;
}

.phone-input {
  flex: 1;
  height: 22px;
  color: #1E2939;
  font-size: 15px;
}

.placeholder {
  color: rgba(30, 41, 57, 0.35);
  font-size: 15px;
}

.rescue-btn {
  margin: 20px 16px 0;
  height: 54px;
  background-color: #FB2C36;
  border-radius: 14px;
  display: flex;
  justify-content: center;
  align-items: center;
  box-shadow: 0px 4px 12px 0px rgba(251, 44, 54, 0.25);
}

.warning-icon {
  width: 20px;
  height: 20px;
  margin-right: 8px;
}

.rescue-btn-text {
  color: #FFFFFF;
  font-size: 17px;
  font-weight: 600;
}

.bottom-space {
  height: 30px;
}
</style>
