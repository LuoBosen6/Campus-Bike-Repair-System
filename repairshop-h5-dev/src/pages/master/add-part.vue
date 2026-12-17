<template>
  <view class="page">
    <PageHeader title="新增配件" :statusBarHeight="statusBarHeight" />

    <view class="content" :style="{ paddingTop: headerHeight + 'px' }">
      <view class="form-card">
        <view class="field">
          <view class="label">
            <text class="label-text">配件名称</text>
            <text class="required">*</text>
          </view>
          <input
            class="input"
            v-model="form.name"
            placeholder="如：48V锂电池"
            placeholder-class="ph"
          />
        </view>

        <view class="field">
          <view class="label">
            <text class="label-text">规格型号</text>
          </view>
          <input
            class="input"
            v-model="form.spec"
            placeholder="如：14寸、防爆等"
            placeholder-class="ph"
          />
        </view>

        <view class="field">
          <view class="label">
            <text class="label-text">单价 (元)</text>
            <text class="required">*</text>
          </view>
          <input
            class="input"
            v-model="form.price"
            type="digit"
            placeholder="0.00"
            placeholder-class="ph"
          />
        </view>

        <view class="field">
          <view class="label">
            <text class="label-text">入库数量</text>
            <text class="required">*</text>
          </view>
          <input
            class="input"
            v-model="form.quantity"
            type="number"
            placeholder="0"
            placeholder-class="ph"
          />
        </view>

        <view class="field">
          <view class="label">
            <text class="label-text">库存预警阈值</text>
          </view>
          <input
            class="input"
            v-model="form.threshold"
            type="number"
            placeholder="默认: 5"
            placeholder-class="ph"
          />
          <text class="hint">当库存低于该数值时，将在列表中高亮提示</text>
        </view>

        <view class="field">
          <view class="label">
            <text class="label-text">当前状态</text>
            <text class="required">*</text>
          </view>
          <view class="select" @click="pickStatus">
            <text class="select-text">{{ form.status }}</text>
            <image class="select-arrow" src="/static/icons/chevron-down.svg" mode="aspectFit"></image>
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
import { addPart, getPart, updatePart } from '@/api/repairshop'

const statusBarHeight = ref(20)
const headerHeight = ref(64)

const form = reactive({
  name: '',
  spec: '',
  price: '',
  quantity: '',
  threshold: '5',
  status: '上架'
})

const statusOptions = ['上架', '下架']
const editingId = ref(null)
const submitting = ref(false)

onLoad(async (options) => {
  editingId.value = Number(options.id) || null
  if (!editingId.value) return
  try {
    const res = await getPart(editingId.value)
    const item = res.data || {}
    form.name = item.partName || ''
    form.spec = item.unit || ''
    form.price = String(item.price ?? '')
    form.quantity = String(item.stock ?? 0)
    form.threshold = String(item.warningThreshold ?? 5)
    form.status = String(item.status) === '0' ? '上架' : '下架'
  } catch (e) { uni.showToast({ title: e?.msg || '配件加载失败', icon: 'none' }) }
})

const pickStatus = () => {
  uni.showActionSheet({
    itemList: statusOptions,
    success: (res) => {
      form.status = statusOptions[res.tapIndex]
    }
  })
}

const onConfirm = async () => {
  if (submitting.value) return
  if (!form.name.trim()) {
    uni.showToast({ title: '请填写配件名称', icon: 'none' })
    return
  }
  if (!form.price || Number(form.price) <= 0) {
    uni.showToast({ title: '请填写单价', icon: 'none' })
    return
  }
  if (!form.quantity || Number(form.quantity) <= 0) {
    uni.showToast({ title: '请填写入库数量', icon: 'none' })
    return
  }
  submitting.value = true
  uni.showLoading({ title: '提交中', mask: true })
  try {
    const payload = {
      priceId: editingId.value,
      partName: form.name.trim(), partCategory: form.spec.trim(), unit: '件',
      price: Number(form.price), stock: Number(form.quantity),
      warningThreshold: Number(form.threshold || 5), status: form.status === '上架' ? '0' : '1'
    }
    if (editingId.value) await updatePart(payload)
    else await addPart(payload)
    uni.hideLoading()
    uni.showToast({ title: editingId.value ? '修改成功' : '新增成功', icon: 'success' })
    setTimeout(() => uni.navigateBack({ delta: 1, fail: () => uni.reLaunch({ url: '/pages/master/parts' }) }), 600)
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
  box-shadow: 0px 1px 10px 0px rgba(0, 0, 0, 0.04);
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

.hint {
  margin-top: 6px;
  color: #99A1AF;
  font-size: 12px;
  line-height: 16px;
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
  color: #364153;
  font-size: 14px;
}

.select-arrow {
  width: 16px;
  height: 16px;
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
