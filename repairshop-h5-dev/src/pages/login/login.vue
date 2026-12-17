<template>
  <view class="login-page">
    <view class="login-bg-circle"></view>
    <view class="login-container">
      <view class="logo-section">
        <view class="logo-box">
          <image class="logo-icon" src="/static/icons/logo.svg" mode="aspectFit"></image>
        </view>
        <text class="app-title">校园修车铺</text>
        <text class="app-subtitle">您的随身校园出行保障专家</text>
      </view>

      <view class="role-tabs">
        <view
          class="role-tab"
          :class="{ active: role === 'users' }"
          @click="switchRole('users')"
        >
          <text class="role-tab-text" :class="{ active: role === 'users' }">我是用户</text>
        </view>
        <view
          class="role-tab"
          :class="{ active: role === 'master' }"
          @click="switchRole('master')"
        >
          <text class="role-tab-text" :class="{ active: role === 'master' }">我是师傅</text>
        </view>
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

      <view class="login-btn" :class="{ disabled: loading }" @click="handleLogin">
        <text class="login-btn-text">{{ loading ? '登录中...' : '登录' }}</text>
      </view>

      <view v-if="role === 'users'" class="helper-links">
        <text class="helper-link" @click="goRegister">注册账号</text>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, computed, onUnmounted } from 'vue'
import { sendSms, login } from '@/api/auth'
import { setToken, setUserInfo } from '@/utils/auth'

const role = ref('users')
const phone = ref('')
const code = ref('')
const loading = ref(false)
const smsLoading = ref(false)
const countdown = ref(0)
let timer = null

const smsCounting = computed(() => countdown.value > 0)
const smsBtnText = computed(() => {
  if (smsLoading.value) return '发送中'
  if (smsCounting.value) return `${countdown.value}s`
  return '获取验证码'
})

const switchRole = (newRole) => {
  role.value = newRole
}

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

const handleLogin = async () => {
  if (loading.value) return
  if (!isPhoneValid(phone.value)) {
    uni.showToast({ title: '请输入正确的手机号', icon: 'none' })
    return
  }
  if (!code.value || code.value.length < 6) {
    uni.showToast({ title: '请输入验证码', icon: 'none' })
    return
  }

  loading.value = true
  uni.showLoading({ title: '登录中...' })
  try {
    const res = await login({
      phone: phone.value,
      code: code.value,
      role: role.value
    })
    const data = res.data || {}
    const loginRole = data.role || role.value
    setToken(data.token)
    setUserInfo(data.user || {}, loginRole)

    uni.hideLoading()
    uni.showToast({ title: '登录成功', icon: 'success' })

    setTimeout(() => {
      const targetUrl = loginRole === 'master' ? '/pages/master/home' : '/pages/student/home'
      uni.reLaunch({ url: targetUrl })
    }, 500)
  } catch (err) {
    uni.hideLoading()
    uni.showToast({ title: err.msg || '登录失败', icon: 'none' })
  } finally {
    loading.value = false
  }
}

const goRegister = () => {
  uni.navigateTo({ url: '/pages/login/register' })
}

onUnmounted(() => {
  if (timer) clearInterval(timer)
})
</script>

<style lang="scss" scoped>
.login-page {
  min-height: 100vh;
  background-color: #FFFFFF;
  position: relative;
  overflow: hidden;
  display: flex;
  justify-content: center;
}

.login-bg-circle {
  width: 256px;
  height: 256px;
  background-color: #EFF6FF;
  border-radius: 50%;
  position: absolute;
  right: -76px;
  top: -128px;
}

.login-container {
  width: 303px;
  padding-top: 90px;
  display: flex;
  flex-direction: column;
  align-items: center;
  position: relative;
  z-index: 1;
}

.logo-section {
  display: flex;
  flex-direction: column;
  align-items: center;
}

.logo-box {
  width: 80px;
  height: 80px;
  border-radius: 24px;
  background-color: #1677FF;
  display: flex;
  justify-content: center;
  align-items: center;
  box-shadow: 0px 4px 6px -4px #BEDBFF, 0px 10px 15px -3px #BEDBFF;
}

.logo-icon {
  width: 40px;
  height: 40px;
  color: #FFFFFF;
}

.app-title {
  margin-top: 16px;
  color: #1E2939;
  font-size: 24px;
  font-weight: 600;
  line-height: 32px;
}

.app-subtitle {
  margin-top: 8px;
  color: #6A7282;
  font-size: 14px;
  line-height: 20px;
}

.role-tabs {
  width: 100%;
  height: 52px;
  margin-top: 34px;
  padding: 4px;
  background-color: #F3F4F6;
  border-radius: 14px;
  display: flex;
}

.role-tab {
  flex: 1;
  display: flex;
  justify-content: center;
  align-items: center;
  border-radius: 10px;
}

.role-tab.active {
  background-color: #FFFFFF;
  box-shadow: 0px 1px 3px 0px rgba(0, 0, 0, 0.1);
}

.role-tab-text {
  color: #6A7282;
  font-size: 14px;
  font-weight: 500;
  line-height: 20px;
}

.role-tab-text.active {
  color: #155DFC;
}

.form-section {
  width: 100%;
  margin-top: 28px;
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

.login-btn {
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

.login-btn.disabled {
  opacity: 0.7;
}

.login-btn-text {
  color: #FFFFFF;
  font-size: 16px;
  font-weight: 500;
  line-height: 24px;
}

.helper-links {
  margin-top: 20px;
  display: flex;
  align-items: center;
  gap: 24px;
}

.helper-link {
  color: #6A7282;
  font-size: 14px;
  line-height: 24px;
}
</style>
