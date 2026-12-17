<template>
  <div class="repairer-page">
    <div class="table-shell">
      <ProTable
        ref="proTableRef"
        :api="{ list: listRepairer, delete: deleteRepairer }"
        :columns="columns"
        rowKey="repairerId"
      >
        <template #actions>
          <a-button v-hasPermi="['repair:repairer:add']" type="primary" class="action-btn" @click="openAdd">
            <template #icon><PlusOutlined /></template>
            添加师傅
          </a-button>
        </template>

        <template #bodyCell="{ column, record }">
          <template v-if="column.key === 'name'">
            <div class="name-cell">
              <span class="name-avatar" :style="{ background: avatarTone(record.name) }">
                {{ (record.name || '?').charAt(0) }}
              </span>
              <div class="name-meta">
                <span class="name-text">{{ record.name || '—' }}</span>
                <span v-if="record.account" class="name-sub">{{ record.account }}</span>
              </div>
            </div>
          </template>
          <template v-else-if="column.key === 'phone'">
            <span class="mono-text">{{ record.phone || '—' }}</span>
          </template>
          <template v-else-if="column.key === 'skills'">
            <template v-if="skillList(record.skills).length">
              <a-tag
                v-for="skill in skillList(record.skills)"
                :key="skill"
                :color="skillColor(skill)"
                class="skill-tag"
              >
                {{ skill }}
              </a-tag>
            </template>
            <span v-else class="muted">—</span>
          </template>
          <template v-else-if="column.key === 'automaticOrder'">
            <span class="pill" :class="record.automaticOrder === '1' ? 'pill-yes' : 'pill-no'">
              {{ record.automaticOrder === '1' ? '是' : record.automaticOrder === '0' ? '否' : '未设置' }}
            </span>
          </template>
          <template v-else-if="column.key === 'workStatus'">
            <span class="dot-status" :class="'ws-' + (record.workStatus ?? '0')">
              <i class="dot" />
              {{ workStatusText(record.workStatus) }}
            </span>
          </template>
          <template v-else-if="column.key === 'status'">
            <span class="pill" :class="record.status === '1' ? 'pill-danger' : 'pill-ok'">
              {{ record.status === '1' ? '禁用' : '正常' }}
            </span>
          </template>
          <template v-else-if="column.key === 'rating'">
            <span class="rating-cell">
              <StarFilled v-if="record.rating != null" class="rating-icon" />
              {{ record.rating != null ? record.rating : '—' }}
            </span>
          </template>
          <template v-else-if="column.key === 'operation'">
            <div class="op-group">
              <a-button v-hasPermi="['repair:repairer:edit']" type="link" size="small" class="op-edit" @click="openEdit(record)">编辑</a-button>
              <a-popconfirm v-hasPermi="['repair:repairer:remove']"
                title="确定删除该维修师傅吗？"
                ok-text="确定"
                cancel-text="取消"
                @confirm="handleDelete(record)"
              >
                <a-button type="link" size="small" danger>删除</a-button>
              </a-popconfirm>
            </div>
          </template>
        </template>
      </ProTable>
    </div>

    <a-modal
      v-model:visible="modalVisible"
      :title="null"
      :destroyOnClose="true"
      :footer="null"
      @cancel="modalVisible = false"
      width="560px"
      class="repairer-modal"
      :bodyStyle="{ padding: 0 }"
    >
      <div class="modal-panel">
        <div class="modal-head">
          <div class="modal-head-icon"><ToolOutlined /></div>
          <div>
            <div class="modal-title">{{ isEdit ? '编辑师傅' : '添加师傅' }}</div>
            <div class="modal-sub">{{ isEdit ? '更新师傅资料与接单设置' : '填写资料后即可加入维修团队' }}</div>
          </div>
        </div>

        <a-form
          ref="formRef"
          :model="formData"
          layout="vertical"
          class="modal-form"
        >
          <a-form-item label="账号" name="account">
            <a-input disabled v-model:value="formData.account" placeholder="系统自动生成" />
          </a-form-item>
          <a-row :gutter="16">
            <a-col :span="12">
              <a-form-item label="姓名" name="name" :rules="[{ required: true, message: '请输入姓名' }]">
                <a-input v-model:value="formData.name" placeholder="请输入姓名" allowClear />
              </a-form-item>
            </a-col>
            <a-col :span="12">
              <a-form-item label="联系电话" name="phone">
                <a-input v-model:value="formData.phone" placeholder="请输入联系电话" allowClear />
              </a-form-item>
            </a-col>
          </a-row>
          <a-form-item label="所属站点" name="stationId">
            <a-select
              v-model:value="formData.stationId"
              placeholder="请选择所属站点"
              allowClear
              show-search
              option-filter-prop="label"
            >
              <a-select-option
                v-for="item in stationOptions"
                :key="item.value"
                :value="item.value"
                :label="item.label"
              >
                {{ item.label }}
              </a-select-option>
            </a-select>
          </a-form-item>
          <a-row :gutter="16">
            <a-col :span="12">
              <a-form-item label="工作状态" name="workStatus">
                <a-select v-model:value="formData.workStatus" placeholder="请选择工作状态">
                  <a-select-option value="0">空闲</a-select-option>
                  <a-select-option value="1">忙碌</a-select-option>
                  <a-select-option value="2">休息</a-select-option>
                </a-select>
              </a-form-item>
            </a-col>
            <a-col :span="12">
              <a-form-item label="账号状态" name="status">
                <a-select v-model:value="formData.status" placeholder="请选择账号状态">
                  <a-select-option value="0">正常</a-select-option>
                  <a-select-option value="1">禁用</a-select-option>
                </a-select>
              </a-form-item>
            </a-col>
          </a-row>
          <a-form-item label="自动接单" name="automaticOrder">
            <div class="switch-row">
              <a-switch
                v-model:checked="formData.automaticOrder"
                checked-children="是"
                un-checked-children="否"
                checkedValue="1"
                unCheckedValue="0"
              />
              <span class="switch-hint">开启后系统将自动分配工单</span>
            </div>
          </a-form-item>
          <a-form-item label="专长（可多选）" name="skills">
            <a-checkbox-group v-model:value="formData.skills" class="skill-group">
              <a-checkbox v-for="opt in plainOptions" :key="opt" :value="opt" class="skill-check">
                {{ opt }}
              </a-checkbox>
            </a-checkbox-group>
          </a-form-item>
        </a-form>

        <div class="modal-foot">
          <a-button @click="modalVisible = false">取消</a-button>
          <a-button type="primary" @click="handleSubmit">{{ isEdit ? '保存修改' : '确认添加' }}</a-button>
        </div>
      </div>
    </a-modal>
  </div>
</template>

<script>
import { ref, reactive } from 'vue';
import ProTable from '@/components/BearJiaProTable/index.vue';
import {
  listRepairer,
  addRepairer,
  updateRepairer,
  deleteRepairer,
} from '@/api/repair_shop/repairer';
import { message } from 'ant-design-vue';
import { listStation } from '@api/repair_shop/station';
import { PlusOutlined, StarFilled, ToolOutlined } from '@ant-design/icons-vue';

const skillColorMap = {
  电池修复: 'blue',
  电机专修: 'purple',
  电机修复: 'purple',
  轮胎: 'orange',
  刹车: 'red',
  综合维修: 'green',
  综合修复: 'green',
  电路维修: 'cyan',
};

const workStatusMap = {
  0: { text: '空闲', color: 'green' },
  1: { text: '忙碌', color: 'orange' },
  2: { text: '休息', color: 'default' },
};

const AVATAR_TONES = ['#0d9488', '#2563eb', '#d97706', '#db2777', '#7c3aed', '#0891b2'];

export default {
  name: 'RepairRepairer',
  components: { ProTable, PlusOutlined, StarFilled, ToolOutlined },
  setup() {
    const proTableRef = ref(null);
    const formRef = ref(null);
    let stationOptions = ref([]);
    const plainOptions = ['轮胎', '刹车', '电池修复', '电机修复', '综合修复'];
    const columns = [
      { title: '姓名', dataIndex: 'name', key: 'name', width: 160 },
      { title: '联系电话', dataIndex: 'phone', key: 'phone', width: 130 },
      { title: '专长', key: 'skills', width: 220 },
      { title: '自动接单', key: 'automaticOrder', width: 100 },
      { title: '所属站点', dataIndex: 'stationName', key: 'stationName', width: 140 },
      { title: '工作状态', key: 'workStatus', width: 100 },
      { title: '账号状态', key: 'status', width: 90 },
      { title: '接单量', dataIndex: 'orderCount', key: 'orderCount', width: 80 },
      { title: '评分', dataIndex: 'rating', key: 'rating', width: 80 },
      { title: '操作', key: 'operation', width: 130, fixed: 'right' },
    ];

    const modalVisible = ref(false);
    const isEdit = ref(false);
    const formData = reactive({
      name: '',
      phone: '',
      skills: [],
      stationId: undefined,
      workStatus: '0',
      status: '0',
      automaticOrder: '0',
    });
    let editingId = null;

    const avatarTone = (name) => {
      if (!name) return AVATAR_TONES[0];
      let hash = 0;
      for (let i = 0; i < name.length; i++) hash = (hash + name.charCodeAt(i) * (i + 1)) % AVATAR_TONES.length;
      return AVATAR_TONES[hash];
    };

    const skillColor = (skill) => {
      if (!skill) return 'default';
      for (const [key, color] of Object.entries(skillColorMap)) {
        if (skill.includes(key)) return color;
      }
      return 'default';
    };

    const skillList = (skills) => {
      if (!skills) return [];
      if (Array.isArray(skills)) return skills.filter(Boolean);
      return String(skills)
        .split(',')
        .map((item) => item.trim())
        .filter(Boolean);
    };

    const workStatusText = (status) => workStatusMap[status]?.text || status || '空闲';
    const workStatusColor = (status) => workStatusMap[status]?.color || 'green';

    const resetForm = () => {
      formData.name = '';
      formData.phone = '';
      formData.specialty = '';
      formData.stationId = undefined;
      formData.workStatus = '0';
      formData.status = '0';
      formData.automaticOrder = '0';
      formData.skills = [];
      formData.account = '';
      editingId = null;
    };

    const loadStationOptions = async () => {
      stationOptions.value = [];
      const res = await listStation({ pageNum: 1, pageSize: 9999 });
      if (res.rows && res.rows.length > 0) {
        stationOptions.value = res.rows.map((item) => ({
          label: item.stationName,
          value: item.id,
        }));
      }
    };

    const openAdd = async () => {
      isEdit.value = false;
      stationOptions.value = [];
      resetForm();
      modalVisible.value = true;
      await loadStationOptions();
    };

    const openEdit = async (record) => {
      isEdit.value = true;
      editingId = record.id;
      await loadStationOptions();

      formData.name = record.name || '';
      formData.phone = record.phone || '';
      formData.specialty = record.specialty || '';
      formData.stationId = record.stationId ? record.stationId * 1 : null;
      formData.workStatus = record.workStatus != null ? String(record.workStatus) : '0';
      formData.status = record.status != null ? String(record.status) : '0';
      formData.automaticOrder = record.automaticOrder != null ? String(record.automaticOrder) : '0';
      formData.account = record.account || '';
      formData.skills = record.skills ? record.skills.split(',') : [];
      modalVisible.value = true;
    };

    const handleSubmit = async () => {
      try {
        await formRef.value.validate();
        const payload = { ...formData };
        payload.skills = payload.skills?.join(',');
        if (isEdit.value) {
          payload.id = editingId;
          await updateRepairer(payload);
          message.success('更新成功');
        } else {
          await addRepairer(payload);
          message.success('添加成功');
        }
        modalVisible.value = false;
        proTableRef.value.refresh();
      } catch (e) {
        // validation error or api error
      }
    };

    const handleDelete = async (record) => {
      let res = await deleteRepairer(record.id);
      if (res?.code == 200) {
        message.success('删除成功');
        proTableRef.value.refresh();
      } else {
        message.error('删除失败');
      }
    };

    return {
      proTableRef,
      listRepairer,
      columns,
      modalVisible,
      isEdit,
      formData,
      formRef,
      skillColor,
      skillList,
      workStatusText,
      workStatusColor,
      avatarTone,
      openAdd,
      openEdit,
      handleSubmit,
      handleDelete,
      stationOptions,
      plainOptions,
    };
  },
};
</script>

<style scoped>
.repairer-page {
  --ink: #0f172a;
  --muted: #64748b;
  --line: #e2e8f0;
  --teal: #0d9488;
  --surface: #ffffff;
  padding: 0 0 20px;
}

.table-shell {
  border-radius: 14px;
  overflow: hidden;
}

.table-shell :deep(.bearjia-pro-table-container) {
  background: transparent;
}

.action-btn {
  border-radius: 8px;
  box-shadow: 0 6px 16px rgba(24, 144, 255, 0.22);
}

.name-cell {
  display: flex;
  align-items: center;
  gap: 10px;
}

.name-avatar {
  width: 34px;
  height: 34px;
  border-radius: 10px;
  color: #fff;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  font-size: 13px;
  font-weight: 700;
  flex-shrink: 0;
  box-shadow: inset 0 0 0 1px rgba(255, 255, 255, 0.25);
}

.name-meta {
  display: flex;
  flex-direction: column;
  min-width: 0;
  line-height: 1.25;
}

.name-text {
  font-weight: 600;
  color: var(--ink);
}

.name-sub {
  font-size: 12px;
  color: var(--muted);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.mono-text {
  font-variant-numeric: tabular-nums;
  letter-spacing: 0.02em;
  color: #334155;
}

.skill-tag {
  margin: 0 4px 4px 0;
  border-radius: 6px;
}

.muted {
  color: rgba(0, 0, 0, 0.25);
}

.pill {
  display: inline-flex;
  align-items: center;
  height: 22px;
  padding: 0 8px;
  border-radius: 999px;
  font-size: 12px;
  font-weight: 600;
  line-height: 1;
}

.pill-yes {
  color: #0f766e;
  background: #ccfbf1;
}

.pill-no {
  color: #64748b;
  background: #f1f5f9;
}

.pill-ok {
  color: #15803d;
  background: #dcfce7;
}

.pill-danger {
  color: #b91c1c;
  background: #fee2e2;
}

.dot-status {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  font-size: 13px;
  color: #334155;
}

.dot-status .dot {
  width: 7px;
  height: 7px;
  border-radius: 50%;
  background: #94a3b8;
}

.dot-status.ws-0 .dot {
  background: #22c55e;
  box-shadow: 0 0 0 3px rgba(34, 197, 94, 0.18);
}

.dot-status.ws-1 .dot {
  background: #f59e0b;
  box-shadow: 0 0 0 3px rgba(245, 158, 11, 0.18);
}

.dot-status.ws-2 .dot {
  background: #94a3b8;
}

.rating-cell {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  color: #d97706;
  font-weight: 700;
}

.rating-icon {
  font-size: 12px;
}

.op-group {
  display: flex;
  align-items: center;
  gap: 2px;
}

.op-edit {
  color: #0d9488;
}

.modal-panel {
  padding: 0;
}

.modal-head {
  display: flex;
  align-items: center;
  gap: 14px;
  padding: 20px 24px 8px;
  background: linear-gradient(180deg, #f0fdfa 0%, #ffffff 100%);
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
  background: linear-gradient(145deg, #14b8a6, #0f766e);
  font-size: 18px;
  box-shadow: 0 8px 18px rgba(13, 148, 136, 0.28);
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

.switch-row {
  display: flex;
  align-items: center;
  gap: 12px;
  min-height: 32px;
}

.switch-hint {
  font-size: 12px;
  color: var(--muted);
}

.skill-group {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  width: 100%;
}

.skill-check {
  margin: 0 !important;
  padding: 6px 12px;
  border: 1px solid var(--line);
  border-radius: 8px;
  background: #f8fafc;
}

.modal-foot {
  display: flex;
  justify-content: flex-end;
  gap: 10px;
  padding: 12px 24px 20px;
  border-top: 1px solid #f1f5f9;
}
</style>
