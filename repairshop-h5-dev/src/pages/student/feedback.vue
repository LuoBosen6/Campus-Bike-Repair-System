<template>
  <view class="page">
    <PageHeader
      title="意见反馈"
      :status-bar-height="statusBarHeight"
      right-text="反馈记录"
      @right="goRecords"
    />

    <!-- 占位，避免内容被固定头部遮挡 -->
    <view :style="{ height: statusBarHeight + 44 + 'px' }"></view>

    <view class="form-card">
      <!-- 反馈标题 -->
      <view class="field">
        <view class="field-label">
          <text class="label-text">反馈标题</text>
          <text class="required">*</text>
        </view>
        <view class="input-box">
          <input
            class="input"
            v-model="form.title"
            placeholder="请输入反馈标题"
            placeholder-class="placeholder"
            maxlength="50"
          />
        </view>
      </view>

      <!-- 反馈类型 -->
      <view class="field">
        <view class="field-label">
          <text class="label-text">反馈类型</text>
          <text class="required">*</text>
        </view>
        <view class="chip-group">
          <view
            v-for="item in typeOptions"
            :key="item.value"
            class="chip"
            :class="{ 'chip-active': form.type === item.value }"
            @click="form.type = item.value"
          >
            <text class="chip-text" :class="{ 'chip-text-active': form.type === item.value }">{{ item.label }}</text>
          </view>
        </view>
      </view>

      <!-- 反馈内容 -->
      <view class="field">
        <view class="field-label">
          <text class="label-text">反馈内容</text>
          <text class="required">*</text>
        </view>
        <view class="textarea-box">
          <textarea
            class="textarea"
            v-model="form.content"
            placeholder="请输入您要反馈的内容描述"
            placeholder-class="placeholder"
            maxlength="500"
          />
        </view>
      </view>

      <!-- 问题附件（选填） -->
      <view class="field">
        <view class="field-label no-required">
          <text class="label-text">问题附件</text>
          <text class="optional">(选填，最多3张)</text>
        </view>
        <view class="upload-row">
          <view
            v-for="(img, idx) in form.images"
            :key="idx"
            class="upload-preview"
          >
            <image class="preview-img" :src="img.preview" mode="aspectFill"></image>
            <view v-if="img.uploading" class="preview-mask">
              <text class="preview-mask-text">上传中</text>
            </view>
            <view class="preview-del" @click="removeImage(idx)">×</view>
          </view>
          <view v-if="form.images.length < 3 && !submitting" class="upload-box" @click="chooseImage">
            <image class="upload-icon" src="/static/icons/camera.svg" mode="aspectFit"></image>
            <text class="upload-text">上传图片</text>
          </view>
        </view>
      </view>

      <!-- 联系电话 -->
      <view class="field">
        <view class="field-label no-required">
          <text class="label-text">联系电话</text>
        </view>
        <view class="input-box input-box-lg">
          <input
            class="input"
            v-model="form.phone"
            type="number"
            maxlength="11"
            placeholder="请输入联系电话"
            placeholder-class="placeholder"
          />
        </view>
      </view>
    </view>

    <!-- 底部提交 -->
    <view class="footer-bar">
      <view class="submit-btn" :class="{ disabled: submitting }" @click="submit">
        <text class="submit-text">{{ submitting ? '提交中...' : '提交' }}</text>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import PageHeader from '@/components/PageHeader.vue'
import { listMyFeedback, submitFeedback } from '@/api/feedback'
import { uploadFile } from '@/utils/upload'
import { displayPhone, getUserInfo } from '@/utils/auth'

const statusBarHeight = ref(20)
const submitting = ref(false)
const typeOptions = [
  { label: '系统相关', value: '1' },
  { label: '功能相关', value: '2' },
  { label: '师傅相关', value: '3' },
  { label: '其他', value: '4' }
]

/** images: { preview, url, uploading } */
const form = reactive({
  title: '',
  type: '2',
  content: '',
  images: [],
  phone: ''
})

onMounted(() => {
  const info = uni.getSystemInfoSync()
  statusBarHeight.value = info.statusBarHeight || 20
  const phone = getUserInfo()?.phone || displayPhone()
  form.phone = phone && phone !== '未绑定手机号' ? phone : ''
})

const goRecords = async () => {
  try {
    const res = await listMyFeedback({ pageNum: 1, pageSize: 5 })
    const statusMap = { '0': '待处理', '1': '处理中', '2': '已处理' }
    const rows = res.rows || []
    const content = rows.length
      ? rows.map(item => `${item.title}（${statusMap[String(item.status)] || '状态未知'}）`).join('\n')
      : '暂无反馈记录'
    uni.showModal({ title: '最近反馈', content, showCancel: false })
  } catch (e) { uni.showToast({ title: e?.msg || '反馈记录加载失败', icon: 'none' }) }
}

const chooseImage = () => {
  const remain = 3 - form.images.length
  if (remain <= 0) return

  uni.chooseImage({
    count: remain,
    sizeType: ['compressed'],
    sourceType: ['album', 'camera'],
    success: async (res) => {
      const paths = res.tempFilePaths || []
      for (const path of paths) {
        const item = reactive({ preview: path, url: '', uploading: true })
        form.images.push(item)
        try {
          item.url = await uploadFile(path)
        } catch (e) {
          const idx = form.images.indexOf(item)
          if (idx >= 0) form.images.splice(idx, 1)
          uni.showToast({ title: e?.msg || '图片上传失败', icon: 'none' })
        } finally {
          item.uploading = false
        }
      }
    }
  })
}

const removeImage = (idx) => {
  form.images.splice(idx, 1)
}

const submit = async () => {
  if (submitting.value) return

  if (!form.title.trim()) {
    uni.showToast({ title: '请输入反馈标题', icon: 'none' })
    return
  }
  if (!form.type) {
    uni.showToast({ title: '请选择反馈类型', icon: 'none' })
    return
  }
  if (!form.content.trim()) {
    uni.showToast({ title: '请输入反馈内容', icon: 'none' })
    return
  }
  if (form.images.some((img) => img.uploading)) {
    uni.showToast({ title: '图片上传中，请稍候', icon: 'none' })
    return
  }

  const imgUrls = form.images.map((img) => img.url).filter(Boolean)

  submitting.value = true
  uni.showLoading({ title: '提交中', mask: true })
  try {
    await submitFeedback({
      title: form.title.trim(),
      type: form.type,
      content: form.content.trim(),
      img: imgUrls.length ? imgUrls.join(',') : '',
      phone: form.phone.trim()
    })
    uni.hideLoading()
    uni.showToast({ title: '提交成功，感谢您的反馈', icon: 'success' })
    setTimeout(() => {
      uni.navigateBack({
        delta: 1,
        fail: () => uni.reLaunch({ url: '/pages/student/home' })
      })
    }, 1200)
  } catch (e) {
    uni.hideLoading()
    uni.showToast({ title: e?.msg || '提交失败，请稍后重试', icon: 'none' })
  } finally {
    submitting.value = false
  }
}
</script>

<style lang="scss" scoped>
.page {
  min-height: 100vh;
  background-color: #F8F8F8;
  padding-bottom: 90px;
}

.form-card {
  margin: 12px 16px 0;
  background-color: #FFFFFF;
  border-radius: 12px;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.03);
  padding: 20px;
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.field {
  display: flex;
  flex-direction: column;
}

.field-label {
  position: relative;
  height: 20px;
  margin-bottom: 8px;
}
.field-label.no-required {
  margin-bottom: 8px;
}
.label-text {
  color: #333333;
  font-size: 14px;
  line-height: 20px;
}
.required {
  color: #FB2C36;
  font-size: 14px;
  margin-left: 2px;
}
.optional {
  color: #99A1AF;
  font-size: 12px;
  margin-left: 4px;
}

.input-box {
  height: 40px;
  background-color: #F9FAFB;
  border-radius: 8px;
  display: flex;
  align-items: center;
  padding: 0 12px;
}
.input-box-lg {
  height: 44px;
  border-radius: 10px;
}
.input {
  width: 100%;
  height: 100%;
  font-size: 14px;
  color: #4A5565;
}
.placeholder {
  color: #99A1AF;
  font-size: 14px;
}

.chip-group {
  display: flex;
  flex-wrap: wrap;
  gap: 16px 14px;
}
.chip {
  min-width: 88px;
  padding: 8px 16px;
  background-color: #F7F8FA;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
}
.chip-active {
  background-color: #1677FF;
}
.chip-text {
  color: #737A86;
  font-size: 14px;
  line-height: 21px;
}
.chip-text-active {
  color: #FFFFFF;
  font-weight: 500;
}

.textarea-box {
  background-color: #F9FAFB;
  border-radius: 10px;
  padding: 12px;
}
.textarea {
  width: 100%;
  height: 110px;
  font-size: 14px;
  color: #4A5565;
  line-height: 21px;
}

.upload-row {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
}
.upload-box {
  width: 80px;
  height: 80px;
  background-color: #F9FAFB;
  border: 1px dashed #D1D5DC;
  border-radius: 10px;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
}
.upload-icon {
  width: 24px;
  height: 24px;
  margin-bottom: 4px;
}
.upload-text {
  color: #99A1AF;
  font-size: 12px;
  line-height: 15px;
}
.upload-preview {
  width: 80px;
  height: 80px;
  border-radius: 10px;
  position: relative;
  overflow: hidden;
}
.preview-img {
  width: 100%;
  height: 100%;
}
.preview-mask {
  position: absolute;
  inset: 0;
  background: rgba(0, 0, 0, 0.45);
  display: flex;
  align-items: center;
  justify-content: center;
}
.preview-mask-text {
  color: #fff;
  font-size: 12px;
}
.preview-del {
  position: absolute;
  top: 0;
  right: 0;
  width: 18px;
  height: 18px;
  background-color: rgba(0, 0, 0, 0.5);
  color: #FFFFFF;
  font-size: 14px;
  line-height: 18px;
  text-align: center;
  border-bottom-left-radius: 8px;
}

.footer-bar {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 0;
  background-color: #FFFFFF;
  padding: 20px 20px 24px;
  z-index: 50;
}
.submit-btn {
  height: 48px;
  background-color: #1677FF;
  border-radius: 24px;
  display: flex;
  align-items: center;
  justify-content: center;
  box-shadow: 0px 4px 12px 0px rgba(86, 119, 252, 0.2);
}
.submit-btn.disabled {
  opacity: 0.7;
}
.submit-text {
  color: #FFFFFF;
  font-size: 16px;
  font-weight: 500;
  line-height: 24px;
}
</style>
