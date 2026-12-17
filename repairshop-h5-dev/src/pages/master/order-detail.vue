<template>
  <view class="page">
    <PageHeader title="工单详情" />

    <view class="content">
      <!-- 工单基本信息 -->
      <view class="card">
        <view class="card-top">
          <view class="time">
            <image class="ico-sm" src="/static/icons/clock.svg" mode="aspectFit"></image>
            <text class="time-text">{{ formatTime(order.createTime) }}</text>
          </view>
          <text class="status" style="color: #1677FF">{{ statusText(order.repairOrder) }}</text>
        </view>
        <view class="card-mid">
          <text class="title">{{ order.title || '工单详情' }}</text>
          <view class="loc">
            <image class="ico-sm" src="/static/icons/location.svg" mode="aspectFit"></image>
            <text class="loc-text">{{ order.locationDetail || order.location || order.stationName || '未填写位置' }}</text>
          </view>
          <view class="contact">
            <image class="ico" src="/static/icons/user.svg" mode="aspectFit"></image>
            <text class="contact-text">{{ order.userName || '用户' }}</text>
            <text class="divider">|</text>
            <image class="ico" src="/static/icons/phone.svg" mode="aspectFit"></image>
            <text class="contact-text">{{ order.userPhone || '—' }}</text>
          </view>
        </view>
        <view class="card-bottom">
          <view class="source src-repair">
            <text class="source-text">{{ typeText(order.type) }}</text>
          </view>
        </view>
      </view>

      <!-- 故障描述 -->
      <view class="card">
        <view class="section-title">故障描述</view>
        <view class="photos" v-if="photos.length">
          <image class="photo" v-for="(p, i) in photos" :key="i" :src="p" mode="aspectFill"></image>
        </view>
        <view class="desc-box">
          <text class="desc-text">{{ order.description || '无' }}</text>
        </view>
      </view>

      <!-- 维修记录与费用核算 -->
      <view class="card">
        <view class="section-title">维修记录与费用核算</view>

        <view class="upload-box" @click="editRepairNote">
          <image class="upload-ico" src="/static/icons/edit.svg" mode="aspectFit"></image>
          <text class="upload-text">{{ repairNote || '填写维修说明' }}</text>
        </view>

        <view class="fee-box">
          <view class="fee-row" @click="editRepairFee">
            <text class="fee-label">本单实际维修总额 (可修改)</text>
            <text class="fee-val blue">¥ {{ repairFee.toFixed(2) }}</text>
          </view>
          <view class="fee-total">
            <text class="fee-total-label">总计</text>
            <text class="fee-total-val">¥ {{ repairFee.toFixed(2) }}</text>
          </view>
        </view>
      </view>
    </view>

    <!-- 底部提交：仅"维修中"可提交完工，避免对已完成/已取消工单二次改价（H-06） -->
    <view class="footer" v-if="String(order.repairOrder) === '2'">
      <view class="submit-btn" @click="submitDone">
        <text class="submit-text">提交完工</text>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref } from 'vue'
import { onLoad } from '@dcloudio/uni-app'
import PageHeader from '@/components/PageHeader.vue'
import { completeWorkOrder, getMasterWorkOrder } from '@/api/workOrder'

const orderId = ref(null)
const order = ref({})
const photos = ref([])
const repairFee = ref(0)
const repairNote = ref('')
const submitting = ref(false)
const statusMap = { '0': '待接单', '1': '待到店', '2': '维修中', '3': '待取车', '4': '已完成', '5': '已取消', '6': '已爽约' }
const typeMap = { '1': '在线报修', '2': '预约维修', '3': '紧急救援' }
const statusText = (value) => statusMap[String(value)] || '未知状态'
const typeText = (value) => typeMap[String(value)] || '未知类型'
const formatTime = (value) => value ? String(value).replace('T', ' ').slice(0, 16) : ''

const loadDetail = async () => {
  try {
    const res = await getMasterWorkOrder(orderId.value)
    order.value = res.data || {}
    photos.value = String(order.value.img || '').split(',').map(s => s.trim()).filter(Boolean)
    repairNote.value = order.value.repairNote || ''
    repairFee.value = Number(order.value.totalAmount || 0)
  } catch (e) { uni.showToast({ title: e?.msg || '工单加载失败', icon: 'none' }) }
}
onLoad((options) => {
  orderId.value = Number(options.id)
  if (!orderId.value) return uni.showToast({ title: '缺少工单ID', icon: 'none' })
  loadDetail()
})

const editRepairNote = () => {
  uni.showModal({
    title: '维修说明', editable: true, content: repairNote.value, placeholderText: '说明故障原因和维修内容',
    success: (res) => { if (res.confirm) repairNote.value = (res.content || '').trim() }
  })
}

const editRepairFee = () => {
  uni.showModal({
    title: '修改维修及配件费', editable: true, placeholderText: '请输入金额（最多两位小数）', content: String(repairFee.value),
    success: (res) => {
      if (!res.confirm) return
      const raw = String(res.content || '').trim()
      // 拒绝科学计数法与超过 DECIMAL(12,2) 的金额（H5-10）
      if (!/^\d+(\.\d{1,2})?$/.test(raw) || Number(raw) > 9999999999.99) {
        return uni.showToast({ title: '金额无效（0 ~ 9999999999.99，最多两位小数）', icon: 'none' })
      }
      repairFee.value = Number(raw)
    }
  })
}

const submitDone = async () => {
  if (submitting.value) return
  if (String(order.value.repairOrder) !== '2') return uni.showToast({ title: '工单状态已变化，请刷新后重试', icon: 'none' })
  if (!repairNote.value) return uni.showToast({ title: '请填写维修说明', icon: 'none' })
  submitting.value = true
  uni.showLoading({ title: '提交中', mask: true })
  try {
    await completeWorkOrder(orderId.value, { repairNote: repairNote.value, totalAmount: Number(repairFee.value) })
    uni.hideLoading()
    uni.showToast({ title: '已提交完工', icon: 'success' })
    setTimeout(() => uni.navigateBack({ delta: 1 }), 800)
  } catch (e) { uni.hideLoading(); uni.showToast({ title: e?.msg || '提交失败', icon: 'none' }) }
  finally { submitting.value = false }
}
</script>

<style lang="scss" scoped>
.page {
  min-height: 100vh;
  background-color: #F8F8F8;
  padding-bottom: 90px;
}

.content {
  padding: 80px 16px 16px;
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
  padding-top: 12px;
  margin-top: 8px;
  border-top: 1px solid #F9FAFB;
}
.source {
  display: inline-flex;
  height: 24px;
  padding: 0 8px;
  border-radius: 4px;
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

.section-title {
  color: #1E2939;
  font-size: 16px;
  font-weight: 500;
  line-height: 27px;
  margin-bottom: 12px;
}

.photos {
  display: flex;
  gap: 6px;
  margin-bottom: 12px;
}
.photo {
  width: 100px;
  height: 84px;
  border-radius: 8px;
  background-color: #E5E7EB;
}
.photo.add {
  display: flex;
  align-items: center;
  justify-content: center;
  border: 1px dashed #CBD5E1;
  background-color: #F9FAFB;
}
.add-text {
  color: #99A1AF;
  font-size: 12px;
}

.desc-box {
  padding: 12px;
  background-color: #F9FAFB;
  border-radius: 14px;
}
.desc-text {
  color: #6B7280;
  font-size: 14px;
  line-height: 24px;
}

.upload-box {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  padding: 12px;
  background-color: #EFF6FF;
  border: 1px dashed #8EC5FF;
  border-radius: 14px;
  margin-bottom: 12px;
}
.upload-ico {
  width: 16px;
  height: 16px;
}
.upload-text {
  color: #155DFC;
  font-size: 14px;
  font-weight: 500;
  line-height: 20px;
}

.part-add {
  padding: 12px;
  border: 1px solid #E5E7EB;
  border-radius: 14px;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 12px;
}
.part-add-text {
  color: #4A5565;
  font-size: 14px;
  font-weight: 500;
  line-height: 20px;
}

.fee-box {
  padding: 16px;
  background-color: #F9FAFB;
  border-radius: 14px;
}
.fee-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 4px 0;
}
.fee-label {
  color: #4A5565;
  font-size: 14px;
  line-height: 20px;
}
.fee-val {
  color: #0A0A0A;
  font-size: 14px;
  line-height: 20px;
}
.fee-val.blue {
  color: #155DFC;
}
.fee-total {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-top: 12px;
  margin-top: 8px;
  border-top: 1px solid #E5E7EB;
}
.fee-total-label {
  color: #1E2939;
  font-size: 16px;
  font-weight: 600;
  line-height: 24px;
}
.fee-total-val {
  color: #FF6900;
  font-size: 16px;
  font-weight: 600;
  line-height: 24px;
}

.footer {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 0;
  padding: 12px 36px;
  background-color: #F8F8F8;
  z-index: 90;
}
.submit-btn {
  height: 42px;
  background-color: #1677FF;
  border-radius: 999px;
  display: flex;
  align-items: center;
  justify-content: center;
  box-shadow: 0px 2px 8px rgba(22, 119, 255, 0.3);
}
.submit-text {
  color: #FFFFFF;
  font-size: 15px;
  font-weight: 500;
  line-height: 22.5px;
  letter-spacing: -0.23px;
}
</style>
