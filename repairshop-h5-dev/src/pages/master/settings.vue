<template>
  <view class="page">
    <PageHeader title="服务与接单设置" :statusBarHeight="statusBarHeight" />

    <view class="content" :style="{ paddingTop: headerTotal + 'px' }">
      <!-- 服务站点设置 -->
      <view class="section">
        <text class="section-title">服务站点设置</text>
        <view class="check-list">
          <view
            class="check-row"
            v-for="(area, i) in areas"
            :key="i"
            @click="toggleArea(i)"
          >
            <view class="checkbox" :class="area.selected ? 'checked' : ''">
              <image v-if="area.selected" class="check-icon" src="/static/icons/check.svg" mode="aspectFit"></image>
            </view>
            <text class="check-label">{{ area.name }}</text>
          </view>
        </view>
        <text class="section-note">* 只有开启服务的区域才会派发相关上门订单</text>
      </view>

      <!-- 接单时段设置 -->
      <view class="section">
        <text class="section-title">接单时段设置</text>

        <view class="period-group" v-for="(group, gi) in periods" :key="gi">
          <text class="period-group-title">{{ group.label }}</text>
          <view class="period-chips">
            <view
              class="period-chip"
              v-for="(slot, si) in group.slots"
              :key="si"
              :class="[slot.disabled ? 'disabled' : '', slot.selected ? 'active' : '']"
              @click="!slot.disabled && toggleSlot(gi, si)"
            >
              <text>{{ slot.label }}</text>
            </view>
          </view>
        </view>
      </view>

      <!-- 自动接单 -->
      <view class="section">
        <view class="switch-row">
          <view class="switch-left">
            <text class="switch-label">自动接单</text>
            <text class="switch-desc">开启后符合区域与时段的工单将自动接单</text>
          </view>
          <view class="switch" :class="autoAccept ? 'switch-on' : 'switch-off'" @click="autoAccept = !autoAccept">
            <view class="switch-knob"></view>
          </view>
        </view>
      </view>

      <!-- 同时最大处理单量 -->
      <view class="section">
        <view class="stepper-row">
          <view class="stepper-left">
            <text class="stepper-label">同时最大处理单量</text>
            <text class="stepper-desc">超过数量后将暂时停止派单</text>
          </view>
          <view class="stepper">
            <view class="step-btn" @click="decrement">−</view>
            <text class="step-num">{{ maxOrders }}</text>
            <view class="step-btn" @click="increment">+</view>
          </view>
        </view>
      </view>

      <!-- 保存 -->
      <view class="save-btn" @click="save">
        <text class="save-btn-text">保存</text>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import PageHeader from '@/components/PageHeader.vue'
import { getUserInfoApi } from '@/api/auth'
import { updateRepairman } from '@/api/repairshop'
import { getUserInfo, setUserInfo } from '@/utils/auth'

const statusBarHeight = ref(20)
const headerTotal = ref(64)

onMounted(async () => {
  try {
    const info = uni.getSystemInfoSync()
    statusBarHeight.value = info.statusBarHeight || 20
    headerTotal.value = statusBarHeight.value + 44
  } catch (e) {}
  try {
    const res = await getUserInfoApi('master')
    const user = setUserInfo(res.data || {}, 'master')
    autoAccept.value = String(user.automaticOrder) === '1'
    maxOrders.value = Number(user.maxNum || 3)
    if (user.serviceAreas) areas.value = JSON.parse(user.serviceAreas)
    if (user.workPeriods) periods.value = JSON.parse(user.workPeriods)
  } catch (e) { /* 登录失效由统一请求处理 */ }
})

const areas = ref([
  { name: '北区宿舍及教学楼', selected: true },
  { name: '南区宿舍及园区', selected: false },
  { name: '东区操场及食堂', selected: false }
])

const periods = ref([
  {
    label: '工作日 (周一至周五)',
    slots: [
      { label: '上午 08:30-12:00', selected: true },
      { label: '下午 13:00-17:00', selected: true },
      { label: '晚间 18:00-21:00', selected: true }
    ]
  },
  {
    label: '周末及节假日',
    slots: [
      { label: '上午 09:00-12:00', selected: true },
      { label: '下午 14:00-18:00', selected: true },
      { label: '晚间 休息不接单', selected: false, disabled: true }
    ]
  }
])

const autoAccept = ref(false)
const maxOrders = ref(3)

const toggleArea = (i) => {
  areas.value[i].selected = !areas.value[i].selected
}
const toggleSlot = (gi, si) => {
  periods.value[gi].slots[si].selected = !periods.value[gi].slots[si].selected
}
const decrement = () => {
  if (maxOrders.value > 1) maxOrders.value--
}
const increment = () => {
  if (maxOrders.value < 20) maxOrders.value++
}
const save = async () => {
  const user = getUserInfo()
  if (!user.id) return uni.showToast({ title: '未获取到师傅信息', icon: 'none' })
  try {
    await updateRepairman({
      id: user.id,
      automaticOrder: autoAccept.value ? '1' : '0',
      maxNum: maxOrders.value,
      serviceAreas: JSON.stringify(areas.value),
      workPeriods: JSON.stringify(periods.value)
    })
    uni.showToast({ title: '设置已保存', icon: 'success' })
  } catch (e) { uni.showToast({ title: e?.msg || '保存失败', icon: 'none' }) }
}
</script>

<style lang="scss" scoped>
.page {
  min-height: 100vh;
  background-color: #F8F8F8;
}
.content {
  padding-left: 16px;
  padding-right: 16px;
  padding-bottom: 40px;
}

.section {
  margin-top: 12px;
  background-color: #FFFFFF;
  border-radius: 12px;
  padding: 16px;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
}

.section-title {
  display: block;
  color: #1E2939;
  font-size: 15px;
  font-weight: 600;
  margin-bottom: 12px;
}

.check-list {
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.check-row {
  display: flex;
  align-items: center;
  gap: 10px;
}

.checkbox {
  width: 20px;
  height: 20px;
  border-radius: 4px;
  border: 1.5px solid #D1D5DB;
  display: flex;
  align-items: center;
  justify-content: center;
}

.checkbox.checked {
  background-color: #1677FF;
  border-color: #1677FF;
}

.check-icon {
  width: 12px;
  height: 12px;
}

.check-label {
  color: #374151;
  font-size: 14px;
}

.section-note {
  display: block;
  margin-top: 12px;
  color: #9CA3AF;
  font-size: 12px;
}

.period-group {
  margin-bottom: 14px;
}

.period-group:last-child {
  margin-bottom: 0;
}

.period-group-title {
  display: block;
  color: #374151;
  font-size: 13px;
  margin-bottom: 10px;
}

.period-chips {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
}

.period-chip {
  padding: 7px 12px;
  border-radius: 8px;
  background-color: #F3F4F6;
  color: #6B7280;
  font-size: 13px;
  border: 1px solid transparent;
}

.period-chip.active {
  background-color: #E8F1FF;
  color: #1677FF;
  border-color: #1677FF;
}

.period-chip.disabled {
  background-color: #F9FAFB;
  color: #C0C6CE;
}

.switch-row,
.stepper-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.switch-left,
.stepper-left {
  display: flex;
  flex-direction: column;
  gap: 4px;
  flex: 1;
}

.switch-label,
.stepper-label {
  color: #1E2939;
  font-size: 15px;
  font-weight: 500;
}

.switch-desc,
.stepper-desc {
  color: #9CA3AF;
  font-size: 12px;
}

.switch {
  width: 50px;
  height: 28px;
  border-radius: 14px;
  position: relative;
  transition: background-color 0.2s;
  flex-shrink: 0;
}

.switch-on {
  background-color: #1677FF;
}

.switch-off {
  background-color: #D1D5DB;
}

.switch-knob {
  position: absolute;
  top: 3px;
  left: 3px;
  width: 22px;
  height: 22px;
  border-radius: 50%;
  background-color: #FFFFFF;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.2);
  transition: transform 0.2s;
}

.switch-on .switch-knob {
  transform: translateX(22px);
}

.stepper {
  display: flex;
  align-items: center;
  gap: 16px;
  flex-shrink: 0;
}

.step-btn {
  width: 30px;
  height: 30px;
  border-radius: 50%;
  background-color: #F3F4F6;
  color: #374151;
  font-size: 20px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.step-num {
  color: #1E2939;
  font-size: 18px;
  font-weight: 600;
  min-width: 20px;
  text-align: center;
}

.save-btn {
  margin-top: 24px;
  height: 48px;
  background-color: #1677FF;
  border-radius: 24px;
  display: flex;
  justify-content: center;
  align-items: center;
  box-shadow: 0px 4px 12px 0px rgba(22, 119, 255, 0.3);
}

.save-btn-text {
  color: #FFFFFF;
  font-size: 16px;
  font-weight: 500;
}
</style>
