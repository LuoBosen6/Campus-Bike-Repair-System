<template>
  <view class="register-page">
    <view class="register-bg-circle"></view>
    <view class="register-container">
      <view class="logo-section">
        <text class="page-title">注册账号</text>
        <text class="page-subtitle">使用手机号完成注册</text>
      </view>

      <view class="form-section">
        <view class="input-row">
          <image class="input-icon" src="/static/icons/phone.svg" mode="aspectFit"></image>
          <input
            class="input-field"
            type="number"
            v-model="phone"
            placeholder="请输入手机号"
            placeholder-class="input-placeholder"
            maxlength="11"
          />
        </view>

        <view class="input-row code-row">
          <image class="input-icon" src="/static/icons/lock.svg" mode="aspectFit"></image>
          <input
            class="input-field"
            type="number"
            v-model="code"
            placeholder="请输入验证码"
            placeholder-class="input-placeholder"
            maxlength="6"
          />
          <view
            class="sms-btn"
            :class="{ disabled: smsCounting || smsLoading }"
            @click="handleSendSms"
          >
            <text class="sms-btn-text">{{ smsBtnText }}</text>
          </view>
        </view>
      </view>

      <view class="register-btn" :class="{ disabled: submitting }" @click="handleRegister">
        <text class="register-btn-text">{{ submitting ? '注册中...' : '注册' }}</text>
      </view>

      <view class="helper-links">
        <text class="helper-link" @click="goLogin">已有账号？去登录</text>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, computed, onUnmounted } from 'vue'
import { sendSms, register } from '@/api/auth'

const phone = ref('')
const code = ref('')
const submitting = ref(false)
const smsLoading = ref(false)
const countdown = ref(0)
let timer = null

const smsCounting = computed(() => countdown.value > 0)
const smsBtnText = computed(() => {
  if (smsLoading.value) return '发送中'
  if (smsCounting.value) return `${countdown.value}s`
  return '获取验证码'
})

const isPhoneValid = (value) => /^1\d{10}$/.test(value)

const startCountdown = () => {
  countdown.value = 60
  clearInterval(timer)
  timer = setInterval(() => {
    countdown.value -= 1
    if (countdown.value <= 0) {
      clearInterval(timer)
      timer = null
      countdown.value = 0
    }
  }, 1000)
}

const handleSendSms = async () => {
  if (smsLoading.value || smsCounting.value) return
  if (!isPhoneValid(phone.value)) {
    uni.showToast({ title: '请输入正确的手机号', icon: 'none' })
    return
  }

  smsLoading.value = true
  try {
    await sendSms(phone.value)
    uni.showToast({ title: '验证码已发送', icon: 'success' })
    startCountdown()
  } catch (err) {
    uni.showToast({ title: err.msg || '发送失败', icon: 'none' })
  } finally {
    smsLoading.value = false
  }
}

const handleRegister = async () => {
  if (submitting.value) return
  if (!isPhoneValid(phone.value)) {
    uni.showToast({ title: '请输入正确的手机号', icon: 'none' })
    return
  }
  if (!code.value || code.value.length < 6) {
    uni.showToast({ title: '请输入验证码', icon: 'none' })
    return
  }

  submitting.value = true
  uni.showLoading({ title: '注册中...' })
  try {
    await register({
      phone: phone.value,
      code: code.value
    })
    uni.hideLoading()
    uni.showToast({ title: '注册成功', icon: 'success' })
    setTimeout(() => {
      uni.navigateBack({
        delta: 1,
        fail: () => uni.reLaunch({ url: '/pages/login/login' })
      })
    }, 800)
  } catch (err) {
    uni.hideLoading()
    uni.showToast({ title: err.msg || '注册失败', icon: 'none' })
  } finally {
    submitting.value = false
  }
}

const goLogin = () => {
  uni.navigateBack({
    delta: 1,
    fail: () => uni.reLaunch({ url: '/pages/login/login' })
  })
}

onUnmounted(() => {
  if (timer) clearInterval(timer)
})
</script>

<style lang="scss" scoped>
.register-page {
  min-height: 100vh;
  background-color: #FFFFFF;
  position: relative;
  overflow: hidden;
  display: flex;
  justify-content: center;
}

.register-bg-circle {
  width: 256px;
  height: 256px;
  background-color: #EFF6FF;
  border-radius: 50%;
  position: absolute;
  right: -76px;
  top: -128px;
}

.register-container {
  width: 303px;
  padding-top: 60px;
  display: flex;
  flex-direction: column;
  align-items: center;
  position: relative;
  z-index: 1;
}

.logo-section {
  width: 100%;
  display: flex;
  flex-direction: column;
  align-items: flex-start;
}

.page-title {
  color: #1E2939;
  font-size: 24px;
  font-weight: 600;
  line-height: 32px;
}

.page-subtitle {
  margin-top: 8px;
  color: #6A7282;
  font-size: 14px;
  line-height: 20px;
}

.form-section {
  width: 100%;
  margin-top: 36px;
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.input-row {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 16px;
  background-color: #F9FAFB;
  border: 1px solid transparent;
  border-radius: 14px;
}

.code-row {
  padding-right: 8px;
}

.input-icon {
  width: 20px;
  height: 20px;
  color: #99A1AF;
}

.input-field {
  flex: 1;
  height: 20px;
  color: #1E2939;
  font-size: 14px;
  line-height: 20px;
}

.input-placeholder {
  color: rgba(30, 41, 57, 0.5);
  font-size: 14px;
}

.sms-btn {
  flex-shrink: 0;
  padding: 8px 12px;
  border-radius: 10px;
  background-color: #E6F4FF;
}

.sms-btn.disabled {
  opacity: 0.6;
}

.sms-btn-text {
  color: #1677FF;
  font-size: 13px;
  line-height: 18px;
  white-space: nowrap;
}

.register-btn {
  width: 100%;
  height: 56px;
  margin-top: 40px;
  display: flex;
  justify-content: center;
  align-items: center;
  background-color: #1677FF;
  border-radius: 14px;
  box-shadow: 0px 2px 4px -2px #BEDBFF, 0px 4px 6px -1px #BEDBFF;
}

.register-btn.disabled {
  opacity: 0.7;
}

.register-btn-text {
  color: #FFFFFF;
  font-size: 16px;
  font-weight: 500;
  line-height: 24px;
}

.helper-links {
  margin-top: 20px;
  display: flex;
  align-items: center;
}

.helper-link {
  color: #6A7282;
  font-size: 14px;
  line-height: 24px;
}
</style>
