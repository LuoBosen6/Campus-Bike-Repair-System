<template>
  <div class="user-page">
    <ProTable
      ref="proTableRef"
      :api="{ list: listUser }"
      :columns="columns"
      :searchFields="searchFields"
      rowKey="id"
    >
      <template #bodyCell="{ column, record }">
        <template v-if="column.key === 'name'">
          <div class="name-cell">
            <span class="name-avatar">{{ (record.name || '?').charAt(0) }}</span>
            <span class="name-text">{{ record.name || '—' }}</span>
          </div>
        </template>
        <template v-else-if="column.key === 'phone'">
          <span class="mono-text">{{ record.phone || '—' }}</span>
        </template>
        <template v-else-if="column.key === 'status'">
          <a-tag :color="record.status === '1' ? 'red' : 'green'">
            {{ statusText(record.status) }}
          </a-tag>
        </template>
        <template v-else-if="column.key === 'createTime'">
          {{ formatTime(record.createTime) }}
        </template>
        <template v-else-if="column.key === 'operation'">
          <a-button type="link" size="small" @click="openDetail(record)">详情</a-button>
        </template>
      </template>
    </ProTable>

    <a-modal
      v-model:visible="detailVisible"
      title="用户详情"
      :footer="null"
      width="560px"
      destroyOnClose
    >
      <div v-if="detailUser" class="user-detail">
        <div class="detail-header">
          <div class="user-avatar">{{ detailUser.name ? detailUser.name.charAt(0) : '?' }}</div>
          <div class="user-basic">
            <div class="user-name">
              {{ detailUser.name || '—' }}
              <a-tag
                :color="detailUser.status === '1' ? 'red' : 'green'"
                style="margin-left: 8px"
              >
                {{ statusText(detailUser.status) }}
              </a-tag>
            </div>
            <div class="user-account">账号 {{ detailUser.account || '—' }}</div>
          </div>
        </div>
        <a-divider />
        <a-descriptions :column="2" size="small" bordered>
          <a-descriptions-item label="用户ID">{{ detailUser.id ?? '—' }}</a-descriptions-item>
          <a-descriptions-item label="账号">{{ detailUser.account || '—' }}</a-descriptions-item>
          <a-descriptions-item label="姓名">{{ detailUser.name || '—' }}</a-descriptions-item>
          <a-descriptions-item label="手机号">{{ detailUser.phone || '—' }}</a-descriptions-item>
          <a-descriptions-item label="状态">{{ statusText(detailUser.status) }}</a-descriptions-item>
          <a-descriptions-item label="注册时间">{{ formatTime(detailUser.createTime) }}</a-descriptions-item>
          <a-descriptions-item label="更新时间" :span="2">
            {{ formatTime(detailUser.updateTime) }}
          </a-descriptions-item>
        </a-descriptions>
      </div>
    </a-modal>
  </div>
</template>

<script>
import { ref } from 'vue';
import ProTable from '@/components/BearJiaProTable/index.vue';
import { listUser, getUserDetail } from '@/api/repair_shop/user';
import { message } from 'ant-design-vue';

export default {
  name: 'RepairUser',
  components: { ProTable },
  setup() {
    const proTableRef = ref(null);

    const columns = [
      { title: '账号', dataIndex: 'account', key: 'account', width: 140 },
      { title: '姓名', dataIndex: 'name', key: 'name', width: 140 },
      { title: '手机号', dataIndex: 'phone', key: 'phone', width: 140 },
      { title: '状态', key: 'status', width: 90 },
      { title: '注册时间', dataIndex: 'createTime', key: 'createTime', width: 180 },
      { title: '操作', key: 'operation', width: 90, fixed: 'right' },
    ];

    // 与 ZxtkUsersMapper.selectAll 条件对齐：name / phone / account / status
    // SearchForm 约定字段名为 name（不是 model）
    const searchFields = [
      { type: 'input', label: '账号', name: 'account', placeholder: '请输入账号' },
      { type: 'input', label: '姓名', name: 'name', placeholder: '请输入姓名' },
      { type: 'input', label: '手机号', name: 'phone', placeholder: '请输入手机号' },
      {
        type: 'select',
        label: '状态',
        name: 'status',
        placeholder: '全部状态',
        options: [
          { label: '全部状态', value: '' },
          { label: '正常', value: '0' },
          { label: '禁用', value: '1' },
        ],
      },
    ];

    const statusText = (status) => {
      if (status === '1' || status === 1) return '禁用';
      return '正常';
    };

    const formatTime = (val) => {
      if (!val) return '—';
      if (typeof val === 'string') return val.length > 19 ? val.slice(0, 19) : val;
      return String(val);
    };

    const detailVisible = ref(false);
    const detailUser = ref(null);

    const openDetail = async (record) => {
      try {
        const res = await getUserDetail(record.id);
        detailUser.value = res?.data || res || { ...record };
        detailVisible.value = true;
      } catch (e) {
        message.error('获取用户详情失败');
      }
    };

    return {
      proTableRef,
      listUser,
      columns,
      searchFields,
      detailVisible,
      detailUser,
      statusText,
      formatTime,
      openDetail,
    };
  },
};
</script>

<style scoped>
.user-page {
  padding-bottom: 16px;
}

.name-cell {
  display: flex;
  align-items: center;
  gap: 8px;
}

.name-avatar {
  width: 28px;
  height: 28px;
  border-radius: 50%;
  background: #1677ff;
  color: #fff;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  font-size: 12px;
  font-weight: 600;
  flex-shrink: 0;
}

.name-text {
  font-weight: 500;
}

.mono-text {
  font-variant-numeric: tabular-nums;
  letter-spacing: 0.02em;
}

.user-detail .detail-header {
  display: flex;
  align-items: center;
  gap: 16px;
}

.user-avatar {
  width: 56px;
  height: 56px;
  border-radius: 50%;
  background: #1677ff;
  color: #fff;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 24px;
  font-weight: bold;
  flex-shrink: 0;
}

.user-name {
  font-size: 18px;
  font-weight: 600;
}

.user-account {
  color: #666;
  margin-top: 4px;
  font-size: 13px;
}
</style>
