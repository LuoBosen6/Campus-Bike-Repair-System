<template>
  <div class="station-page">
    <div class="page-hero">
      <div class="hero-main">
        <div class="hero-copy">
          <h2 class="hero-title">维修站点</h2>
          <p class="hero-desc">维护校区维修点位置、营业时段与值班电话</p>
        </div>
        <a-button v-hasPermi="['repair:station:add']" type="primary" class="hero-btn" @click="openAdd">
          <template #icon><PlusOutlined /></template>
          新增站点
        </a-button>
      </div>

      <div class="hero-stats">
        <div class="stat-item">
          <div class="stat-value">{{ stations.length }}</div>
          <div class="stat-label">站点总数</div>
        </div>
        <div class="stat-divider" />
        <div class="stat-item">
          <div class="stat-value open">{{ openCount }}</div>
          <div class="stat-label">营业中</div>
        </div>
        <div class="stat-divider" />
        <div class="stat-item">
          <div class="stat-value closed">{{ closedCount }}</div>
          <div class="stat-label">临时关停</div>
        </div>
      </div>
      <div class="hero-decor" aria-hidden="true" />
    </div>

    <a-spin :spinning="loading">
      <a-empty
        v-if="!loading && stations.length === 0"
        description="暂无站点，点击右上角新增"
        class="empty-box"
      />
      <a-row v-else :gutter="[18, 18]">
        <a-col
          v-for="station in stations"
          :key="station.id || station.stationId"
          :xs="24"
          :sm="12"
          :lg="8"
          :xl="6"
        >
          <div class="station-card" :class="{ closed: station.status !== '0' }">
            <div class="card-accent" />
            <div class="station-header">
              <div class="station-avatar">
                <ShopOutlined />
              </div>
              <div class="station-title">
                <div class="station-name" :title="station.stationName">
                  {{ station.stationName }}
                </div>
                <span class="status-chip" :class="station.status === '0' ? 'is-open' : 'is-closed'">
                  <i class="status-dot" />
                  {{ station.status === '0' ? '营业中' : '临时关停' }}
                </span>
              </div>
            </div>

            <div class="station-info">
              <div class="info-item">
                <span class="info-icon-wrap"><EnvironmentOutlined /></span>
                <span class="info-text">{{ station.location || '暂无地址' }}</span>
              </div>
              <div class="info-item">
                <span class="info-icon-wrap"><PhoneOutlined /></span>
                <span class="info-text">{{ station.dutyPhone || '暂无电话' }}</span>
              </div>
              <div class="info-item">
                <span class="info-icon-wrap"><ClockCircleOutlined /></span>
                <span class="info-text">{{ formatHours(station.openTime, station.closeTime) }}</span>
              </div>
            </div>

            <div class="station-actions">
              <a-button v-hasPermi="['repair:station:edit']" class="edit-btn" size="small" @click="openEdit(station)">编辑</a-button>
              <a-popconfirm v-hasPermi="['repair:station:remove']"
                title="你确定要删除该站点吗?"
                ok-text="确定"
                cancel-text="取消"
                @confirm="() => confirmDelete(station)"
                @cancel="cancelDelete"
              >
                <a-button size="small" danger ghost>删除</a-button>
              </a-popconfirm>
            </div>
          </div>
        </a-col>
      </a-row>
    </a-spin>

    <a-modal
      v-model:visible="modalVisible"
      :title="null"
      :destroyOnClose="true"
      :footer="null"
      wrapClassName="station-modal"
      @cancel="modalVisible = false"
      width="540px"
      :bodyStyle="{ padding: '0' }"
    >
      <div class="modal-panel">
        <div class="modal-head">
          <div class="modal-head-icon"><ShopOutlined /></div>
          <div>
            <div class="modal-title">{{ isEdit ? '编辑站点' : '新增站点' }}</div>
            <div class="modal-sub">{{ isEdit ? '更新站点信息与营业状态' : '填写后即可在地图与分配中使用' }}</div>
          </div>
        </div>

        <a-form ref="formRef" :model="formData" layout="vertical" class="modal-form">
          <a-form-item
            label="站点名称"
            name="stationName"
            :rules="[{ required: true, message: '请输入站点名称' }]"
          >
            <a-input v-model:value="formData.stationName" placeholder="请输入站点名称" allowClear />
          </a-form-item>
          <a-form-item
            label="详细地址"
            name="location"
            :rules="[{ required: true, message: '请输入详细地址' }]"
          >
            <a-input v-model:value="formData.location" placeholder="请输入详细地址" allowClear />
          </a-form-item>
          <a-form-item label="联系电话" name="dutyPhone">
            <a-input v-model:value="formData.dutyPhone" placeholder="请输入联系电话" allowClear />
          </a-form-item>
          <a-form-item label="营业时间">
            <div class="time-range">
              <a-time-picker
                v-model:value="formData.openTime"
                valueFormat="HH:mm:ss"
                placeholder="开始"
                style="width: 100%"
              />
              <span class="time-sep">至</span>
              <a-time-picker
                v-model:value="formData.closeTime"
                valueFormat="HH:mm:ss"
                placeholder="结束"
                style="width: 100%"
              />
            </div>
          </a-form-item>
          <a-form-item
            label="状态"
            name="status"
            :rules="[{ required: true, message: '请选择状态' }]"
          >
            <a-radio-group v-model:value="formData.status" class="status-radios" button-style="solid">
              <a-radio-button value="0">营业中</a-radio-button>
              <a-radio-button value="1">临时关停</a-radio-button>
            </a-radio-group>
          </a-form-item>
        </a-form>

        <div class="modal-foot">
          <a-button @click="modalVisible = false">取消</a-button>
          <a-button type="primary" @click="handleSubmit">{{ isEdit ? '保存修改' : '确认新增' }}</a-button>
        </div>
      </div>
    </a-modal>
  </div>
</template>

<script>
import { ref, reactive, computed, onMounted } from 'vue';
import { listStation, addStation, updateStation, deleteStation } from '@/api/repair_shop/station';
import { message } from 'ant-design-vue';
import {
  PlusOutlined,
  ShopOutlined,
  EnvironmentOutlined,
  PhoneOutlined,
  ClockCircleOutlined,
} from '@ant-design/icons-vue';

export default {
  name: 'RepairStation',
  components: {
    PlusOutlined,
    ShopOutlined,
    EnvironmentOutlined,
    PhoneOutlined,
    ClockCircleOutlined,
  },
  setup() {
    let loading = ref(false);
    const stations = ref([]);
    const formRef = ref(null);

    const openCount = computed(() => stations.value.filter((s) => s.status === '0').length);
    const closedCount = computed(() => stations.value.filter((s) => s.status !== '0').length);

    const loadData = async () => {
      loading.value = true;
      const res = await listStation();
      loading.value = false;
      stations.value = res.rows || [];
    };

    onMounted(() => {
      loadData();
    });

    const modalVisible = ref(false);
    const isEdit = ref(false);
    const formData = reactive({
      stationName: '',
      location: '',
      openTime: '',
      closeTime: '',
      status: '0',
      dutyPhone: '',
    });
    let editingId = null;

    const formatHours = (openTime, closeTime) => {
      const start = openTime ? String(openTime).slice(0, 5) : '';
      const end = closeTime ? String(closeTime).slice(0, 5) : '';
      if (!start && !end) return '暂未设置';
      return `${start || '--'} - ${end || '--'}`;
    };

    const resetForm = () => {
      formData.stationName = '';
      formData.location = '';
      formData.dutyPhone = '';
      formData.openTime = '';
      formData.closeTime = '';
      formData.status = '0';
      editingId = null;
    };

    const openAdd = () => {
      isEdit.value = false;
      resetForm();
      modalVisible.value = true;
    };

    const openEdit = (station) => {
      isEdit.value = true;
      editingId = station.id;
      formData.stationName = station.stationName;
      formData.location = station.location;
      formData.dutyPhone = station.dutyPhone;
      formData.openTime = station.openTime || '';
      formData.closeTime = station.closeTime || '';
      formData.status = station.status || '0';
      modalVisible.value = true;
    };

    const confirmDelete = async (row) => {
      try {
        await deleteStation([row.id]);
        message.success('删除成功');
        await loadData();
      } catch (e) {
        message.error('删除失败');
      }
    };

    const cancelDelete = () => {};

    const handleSubmit = async () => {
      try {
        await formRef.value.validate();
        const payload = { ...formData };
        if (isEdit.value) {
          payload.id = editingId;
          await updateStation(payload);
          message.success('更新成功');
        } else {
          await addStation(payload);
          message.success('添加成功');
        }
        modalVisible.value = false;
        await loadData();
      } catch (e) {
        // validation error or api error
      }
    };

    return {
      stations,
      openCount,
      closedCount,
      modalVisible,
      isEdit,
      formData,
      formRef,
      openAdd,
      openEdit,
      handleSubmit,
      confirmDelete,
      cancelDelete,
      loading,
      formatHours,
    };
  },
};
</script>

<style scoped>
.station-page {
  --ink: #0f172a;
  --muted: #64748b;
  --line: #e2e8f0;
  --blue: #1677ff;
  padding: 0 0 20px;
}

.page-hero {
  position: relative;
  overflow: hidden;
  border-radius: 14px;
  padding: 22px 24px 18px;
  margin-bottom: 18px;
  background:
    linear-gradient(135deg, rgba(22, 119, 255, 0.12) 0%, rgba(37, 99, 235, 0.08) 45%, rgba(255, 255, 255, 0.95) 100%),
    linear-gradient(180deg, #f8fafc 0%, #ffffff 100%);
  border: 1px solid var(--line);
}

.hero-main {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  gap: 16px;
  position: relative;
  z-index: 1;
}

.hero-title {
  margin: 0;
  font-size: 22px;
  font-weight: 700;
  letter-spacing: -0.02em;
  color: var(--ink);
}

.hero-desc {
  margin: 6px 0 0;
  font-size: 13px;
  color: var(--muted);
}

.hero-btn {
  border-radius: 8px;
  box-shadow: 0 6px 16px rgba(22, 119, 255, 0.22);
  flex-shrink: 0;
}

.hero-stats {
  position: relative;
  z-index: 1;
  margin-top: 18px;
  display: flex;
  align-items: stretch;
  gap: 0;
  padding: 12px 4px 2px;
  border-top: 1px dashed #cbd5e1;
}

.stat-item {
  flex: 1;
  text-align: center;
}

.stat-value {
  font-size: 22px;
  font-weight: 700;
  color: var(--ink);
  font-variant-numeric: tabular-nums;
  line-height: 1.2;
}

.stat-value.open {
  color: #1677ff;
}

.stat-value.closed {
  color: #d97706;
}

.stat-label {
  margin-top: 2px;
  font-size: 12px;
  color: var(--muted);
}

.stat-divider {
  width: 1px;
  background: #e2e8f0;
  margin: 4px 0;
}

.hero-decor {
  position: absolute;
  right: -30px;
  top: -60px;
  width: 200px;
  height: 200px;
  border-radius: 50%;
  background: radial-gradient(circle, rgba(22, 119, 255, 0.16) 0%, transparent 70%);
  pointer-events: none;
}

.empty-box {
  padding: 72px 0;
  background: #fff;
  border-radius: 14px;
  border: 1px dashed var(--line);
}

.station-card {
  position: relative;
  height: 100%;
  border-radius: 14px;
  overflow: hidden;
  background: #fff;
  border: 1px solid var(--line);
  box-shadow: 0 1px 2px rgba(15, 23, 42, 0.04);
  padding: 18px 16px 14px;
  transition: transform 0.2s ease, box-shadow 0.2s ease, border-color 0.2s ease;
}

.station-card:hover {
  transform: translateY(-3px);
  box-shadow: 0 12px 28px rgba(15, 23, 42, 0.08);
  border-color: #cbd5e1;
}

.card-accent {
  position: absolute;
  left: 0;
  top: 0;
  bottom: 0;
  width: 4px;
  background: linear-gradient(180deg, #69b1ff, #1677ff);
}

.station-card.closed .card-accent {
  background: linear-gradient(180deg, #fbbf24, #d97706);
}

.station-header {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 16px;
  padding-left: 4px;
}

.station-avatar {
  width: 44px;
  height: 44px;
  border-radius: 12px;
  background: linear-gradient(145deg, #e6f4ff, #bae0ff);
  color: #1677ff;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 20px;
  flex-shrink: 0;
}

.station-card.closed .station-avatar {
  background: linear-gradient(145deg, #fef3c7, #fde68a);
  color: #b45309;
}

.station-title {
  min-width: 0;
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.station-name {
  font-size: 16px;
  font-weight: 700;
  color: var(--ink);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.status-chip {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  width: fit-content;
  height: 22px;
  padding: 0 8px;
  border-radius: 999px;
  font-size: 12px;
  font-weight: 600;
}

.status-chip.is-open {
  color: #0958d9;
  background: #e6f4ff;
}

.status-chip.is-closed {
  color: #b45309;
  background: #fef3c7;
}

.status-dot {
  width: 6px;
  height: 6px;
  border-radius: 50%;
  background: currentColor;
}

.station-info {
  display: flex;
  flex-direction: column;
  gap: 10px;
  min-height: 96px;
  padding-left: 4px;
}

.info-item {
  display: flex;
  align-items: flex-start;
  gap: 10px;
  color: #334155;
  font-size: 13px;
  line-height: 1.5;
}

.info-icon-wrap {
  width: 26px;
  height: 26px;
  border-radius: 8px;
  background: #f1f5f9;
  color: #64748b;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  font-size: 13px;
}

.info-text {
  word-break: break-all;
  padding-top: 3px;
}

.station-actions {
  margin-top: 14px;
  padding: 12px 4px 0;
  border-top: 1px solid #f1f5f9;
  display: flex;
  justify-content: flex-end;
  gap: 8px;
}

.edit-btn {
  color: #1677ff;
  border-color: #91caff;
  background: #e6f4ff;
}

.edit-btn:hover {
  color: #0958d9 !important;
  border-color: #69b1ff !important;
  background: #bae0ff !important;
}

.modal-panel {
  padding: 0;
  margin: 0;
}

.modal-head {
  display: flex;
  align-items: center;
  gap: 14px;
  margin: 0;
  padding: 20px 24px 16px;
  background: linear-gradient(180deg, #e6f4ff 0%, #ffffff 100%);
  border-bottom: 1px solid #f1f5f9;
}

.modal-head-icon {
  width: 42px;
  height: 42px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #fff;
  background: linear-gradient(145deg, #4096ff, #1677ff);
  font-size: 18px;
  box-shadow: 0 8px 18px rgba(22, 119, 255, 0.28);
}

.modal-title {
  font-size: 17px;
  font-weight: 700;
  color: var(--ink);
}

.modal-sub {
  margin-top: 2px;
  font-size: 12px;
  color: var(--muted);
}

.modal-form {
  padding: 16px 24px 4px;
}

.status-radios :deep(.ant-radio-button-wrapper) {
  border-radius: 0;
}

.status-radios :deep(.ant-radio-button-wrapper:first-child) {
  border-radius: 8px 0 0 8px;
}

.status-radios :deep(.ant-radio-button-wrapper:last-child) {
  border-radius: 0 8px 8px 0;
}

.modal-foot {
  display: flex;
  justify-content: flex-end;
  gap: 10px;
  padding: 12px 24px 20px;
  border-top: 1px solid #f1f5f9;
}

.time-range {
  display: flex;
  align-items: center;
  gap: 8px;
}

.time-sep {
  color: rgba(0, 0, 0, 0.45);
  flex-shrink: 0;
}

@media (max-width: 576px) {
  .hero-main {
    flex-direction: column;
  }

  .hero-btn {
    width: 100%;
  }
}
</style>

<!-- Modal 挂到 body，需非 scoped 才能清掉默认边距 -->
<style>
.station-modal .ant-modal-content {
  padding: 0 !important;
  overflow: hidden;
}

.station-modal .ant-modal-body {
  padding: 0 !important;
}

.station-modal .ant-modal-close {
  top: 16px;
  right: 16px;
}
</style>
