<template>
  <view class="page">
    <PageHeader title="新增人员" :statusBarHeight="statusBarHeight" />

    <view class="content" :style="{ paddingTop: headerHeight + 'px' }">
      <view class="form-card">
        <view class="field">
          <view class="label">
            <text class="label-text">姓名</text>
            <text class="required">*</text>
          </view>
          <input
            class="input"
            v-model="form.name"
            placeholder="请输入姓名"
            placeholder-class="ph"
          />
        </view>

        <view class="field">
          <view class="label">
            <text class="label-text">手机号</text>
            <text class="required">*</text>
          </view>
          <input
            class="input"
            v-model="form.phone"
            type="number"
            maxlength="11"
            placeholder="请输入手机号"
            placeholder-class="ph"
          />
        </view>

        <view class="field">
          <view class="label">
            <text class="label-text">工号</text>
            <text class="required">*</text>
          </view>
          <input
            class="input"
            v-model="form.code"
            placeholder="如：M003"
            placeholder-class="ph"
          />
        </view>

        <view class="field">
          <view class="label">
            <text class="label-text">服务区域</text>
          </view>
          <view class="select" @click="pickArea">
            <text class="select-text">{{ form.area }}</text>
            <image class="select-arrow" src="/static/icons/chevron-down.svg" mode="aspectFit"></image>
          </view>
        </view>

        <view class="field">
          <view class="label">
            <text class="label-text">账号状态</text>
          </view>
          <view class="status-group">
            <view
              class="status-btn"
              :class="{ active: form.status === '正常' }"
              @click="form.status = '正常'"
            >
              <text class="status-btn-text" :class="{ active: form.status === '正常' }">正常</text>
            </view>
            <view
              class="status-btn"
              :class="{ active: form.status === '停用' }"
              @click="form.status = '停用'"
            >
              <text class="status-btn-text" :class="{ active: form.status === '停用' }">停用</text>
            </view>
          </view>
        </view>
      </view>

      <view class="confirm-btn" @click="onConfirm">
        <text class="confirm-text">确认</text>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { onLoad } from '@dcloudio/uni-app'
import PageHeader from '@/components/PageHeader.vue'
import { addRepairman, getRepairman, updateManagedRepairman } from '@/api/repairshop'

const statusBarHeight = ref(20)
const headerHeight = ref(64)

const form = reactive({
  name: '',
  phone: '',
  code: '',
  area: '全校区',
  status: '正常'
})

const areaOptions = ['全校区', '北区', '南区', '东区', '西区']
const editingId = ref(null)
const submitting = ref(false)

onLoad(async (options) => {
  editingId.value = Number(options.id) || null
  if (!editingId.value) return
  try {
    const res = await getRepairman(editingId.value)
    const item = res.data
    if (!item) throw { msg: '人员不存在' }
    form.name = item.name || ''; form.phone = item.phone || ''; form.code = item.jobNumber || ''
    form.status = String(item.status) === '1' ? '停用' : '正常'
  } catch (e) { uni.showToast({ title: e?.msg || '人员加载失败', icon: 'none' }) }
})

const pickArea = () => {
  uni.showActionSheet({
    itemList: areaOptions,
    success: (res) => {
      form.area = areaOptions[res.tapIndex]
    }
  })
}

const onConfirm = async () => {
  if (submitting.value) return
  if (!form.name.trim()) {
    uni.showToast({ title: '请填写姓名', icon: 'none' })
    return
  }
  if (!/^1\d{10}$/.test(form.phone)) {
    uni.showToast({ title: '请输入正确的手机号', icon: 'none' })
    return
  }
  if (!form.code.trim()) {
    uni.showToast({ title: '请填写工号', icon: 'none' })
    return
  }
  submitting.value = true
  uni.showLoading({ title: '提交中', mask: true })
  try {
    const payload = { id: editingId.value, name: form.name.trim(), phone: form.phone, jobNumber: form.code.trim(), status: form.status === '正常' ? '0' : '1' }
    if (editingId.value) await updateManagedRepairman(payload)
    else await addRepairman(payload)
    uni.hideLoading()
    uni.showToast({ title: editingId.value ? '修改成功' : '新增成功', icon: 'success' })
    setTimeout(() => uni.navigateBack({ delta: 1, fail: () => uni.reLaunch({ url: '/pages/master/mechanics' }) }), 600)
  } catch (e) { uni.hideLoading(); uni.showToast({ title: e?.msg || '保存失败', icon: 'none' }) }
  finally { submitting.value = false }
}

const computeHeader = () => {
  try {
    const info = uni.getSystemInfoSync()
    const sb = info.statusBarHeight || 20
    statusBarHeight.value = sb
    headerHeight.value = sb + 44
  } catch (e) {
    headerHeight.value = 64
  }
}
computeHeader()
</script>

<style lang="scss" scoped>
.page {
  min-height: 100vh;
  background-color: #F8F8F8;
}

.content {
  padding: 16px;
  padding-bottom: 30px;
}

.form-card {
  background-color: #FFFFFF;
  border-radius: 12px;
  padding: 16px;
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.05);
}

.field {
  display: flex;
  flex-direction: column;
  padding-bottom: 16px;
}

.field:last-child {
  padding-bottom: 8px;
}

.label {
  display: flex;
  align-items: center;
  margin-bottom: 8px;
}

.label-text {
  color: #364153;
  font-size: 14px;
  font-weight: 500;
  line-height: 20px;
}

.required {
  color: #FB2C36;
  font-size: 14px;
  font-weight: 500;
  line-height: 20px;
}

.input {
  height: 46px;
  padding: 12px;
  background-color: #F9FAFB;
  border-radius: 12px;
  font-size: 14px;
  color: #0A0A0A;
}

.ph {
  color: rgba(10, 10, 10, 0.5);
}

.select {
  height: 46px;
  padding: 12px;
  background-color: #F9FAFB;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.select-text {
  color: #0A0A0A;
  font-size: 14px;
}

.select-arrow {
  width: 16px;
  height: 16px;
}

.status-group {
  display: flex;
  gap: 12px;
  margin-top: 8px;
}

.status-btn {
  flex: 1;
  height: 46px;
  display: flex;
  align-items: center;
  justify-content: center;
  background-color: #F9FAFB;
  border: 1px solid #E5E7EB;
  border-radius: 12px;
}

.status-btn.active {
  background-color: #EFF6FF;
  border-color: #2B7FFF;
}

.status-btn-text {
  color: #4A5565;
  font-size: 14px;
  font-weight: 500;
}

.status-btn-text.active {
  color: #155DFC;
}

.confirm-btn {
  margin-top: 34px;
  margin-left: auto;
  margin-right: auto;
  width: 303px;
  height: 42px;
  background-color: #1677FF;
  border-radius: 999px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.confirm-text {
  color: #FFFFFF;
  font-size: 15px;
  font-weight: 500;
  letter-spacing: -0.23px;
  line-height: 22.5px;
}
</style>
