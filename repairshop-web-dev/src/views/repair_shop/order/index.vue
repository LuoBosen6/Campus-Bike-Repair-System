<template>
  <div class="order-page">
    <a-tabs v-model:active-key="activeMainTab">
      <a-tab-pane key="overview" tab="工单总览">
        <a-segmented v-model:value="activeType" :options="typeOptions" class="type-filter" />
      </a-tab-pane>
      <a-tab-pane key="repairing" tab="处理中" />
      <a-tab-pane key="completed" tab="已完成" />
    </a-tabs>

    <div class="load-more-bar">
      <span v-if="orderTotal > allOrders.length">
        共 {{ orderTotal }} 条，已加载 {{ allOrders.length }} 条
      </span>
      <span v-else>共 {{ allOrders.length }} 条</span>
      <a-button
        v-if="allOrders.length < orderTotal"
        type="link"
        size="small"
        :loading="loading"
        @click="loadMore"
      >加载更多</a-button>
    </div>

    <a-table
      :columns="columns"
      :data-source="currentOrders"
      :loading="loading"
      row-key="databaseId"
      bordered
      :pagination="{
        pageSize: 10,
        showSizeChanger: true,
        showTotal: (total) => '共 ' + total + ' 条',
      }"
      :scroll="{ x: 980 }"
    >
      <template #bodyCell="{ column, record }">
        <template v-if="column.key === 'type'">
          <a-tag :color="typeColorMap[record.type]">{{ record.type }}</a-tag>
        </template>
        <template v-else-if="column.key === 'status'">
          <a-tag :color="statusColorMap[record.status] || 'default'">{{ record.status }}</a-tag>
        </template>
        <template v-else-if="column.key === 'operation'">
          <a-button type="link" size="small" @click="openDetail(record)">查看详情</a-button>
        </template>
      </template>
    </a-table>

    <a-modal v-model:open="detailVisible" title="工单详情" :footer="null" width="680px">
      <a-descriptions v-if="detailOrder" :column="2" size="small" bordered>
        <a-descriptions-item label="工单号">{{ detailOrder.id }}</a-descriptions-item>
        <a-descriptions-item label="类型">
          <a-tag :color="typeColorMap[detailOrder.type]">{{ detailOrder.type }}</a-tag>
        </a-descriptions-item>
        <a-descriptions-item label="状态">{{ detailOrder.status }}</a-descriptions-item>
        <a-descriptions-item label="提交时间">{{ detailOrder.submitTime }}</a-descriptions-item>
        <a-descriptions-item label="报修用户"
          >{{ detailOrder.userName || '-' }} /
          {{ detailOrder.userPhone || '-' }}</a-descriptions-item
        >
        <a-descriptions-item label="负责师傅">{{ detailOrder.repairer }}</a-descriptions-item>
        <a-descriptions-item label="车辆位置" :span="2">{{
          detailOrder.location
        }}</a-descriptions-item>
        <a-descriptions-item label="故障描述" :span="2">{{
          detailOrder.description || '-'
        }}</a-descriptions-item>
        <a-descriptions-item label="维修备注" :span="2">{{
          detailOrder.repairNote || '-'
        }}</a-descriptions-item>
        <a-descriptions-item label="结算金额"
          >¥{{ Number(detailOrder.totalAmount || 0).toFixed(2) }}</a-descriptions-item
        >
      </a-descriptions>
    </a-modal>
  </div>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue';
import { message } from 'ant-design-vue';
import { getOrderDetail, listOrder } from '@/api/repair_shop/order';

const typeOptions = [
  { label: '在线报修', value: '在线报修' },
  { label: '预约报修', value: '预约报修' },
  { label: '紧急救援', value: '紧急救援' },
];
const typeColorMap = { 在线报修: 'blue', 预约报修: 'purple', 紧急救援: 'red' };
const statusColorMap = {
  待接单: 'orange',
  待到店: 'cyan',
  维修中: 'blue',
  待取车: 'gold',
  已完成: 'green',
  已取消: 'default',
  已爽约: 'volcano',
};
const typeTextMap = { 1: '在线报修', 2: '预约报修', 3: '紧急救援' };
const statusTextMap = {
  0: '待接单',
  1: '待到店',
  2: '维修中',
  3: '待取车',
  4: '已完成',
  5: '已取消',
  6: '已爽约',
};

const columns = [
  { title: '工单号', dataIndex: 'id', key: 'id', width: 190 },
  { title: '类型', key: 'type', width: 110 },
  { title: '故障描述', dataIndex: 'description', key: 'description', ellipsis: true },
  { title: '状态', key: 'status', width: 100 },
  { title: '负责师傅', dataIndex: 'repairer', key: 'repairer', width: 110 },
  { title: '提交时间', dataIndex: 'submitTime', key: 'submitTime', width: 170 },
  { title: '操作', key: 'operation', width: 100, fixed: 'right' },
];

const loading = ref(false);
const allOrders = ref([]);
const orderTotal = ref(0);
const pageNum = ref(1);
const pageSize = 100;
const activeMainTab = ref('overview');
const activeType = ref('在线报修');
const detailVisible = ref(false);
const detailOrder = ref(null);

const normalizeOrder = (item) => ({
  ...item,
  id: item.workOrderNo,
  databaseId: item.id,
  type: typeTextMap[String(item.type)] || '未知类型',
  status: statusTextMap[String(item.repairOrder)] || '未知状态',
  repairer: item.repairmanName || '待分配',
  submitTime: item.createTime ? String(item.createTime).replace('T', ' ').slice(0, 19) : '',
  location: item.locationDetail || item.location || item.stationName || '未填写',
  repairNote: item.repairNote || '',
});

const currentOrders = computed(() => {
  if (activeMainTab.value === 'repairing') {
    return allOrders.value.filter((item) => ['待到店', '维修中', '待取车'].includes(item.status));
  }
  if (activeMainTab.value === 'completed') {
    return allOrders.value.filter((item) => item.status === '已完成');
  }
  return allOrders.value.filter((item) => item.type === activeType.value);
});

async function loadOrders(reset = false) {
  if (loading.value) return;
  if (reset) {
    pageNum.value = 1;
    allOrders.value = [];
    orderTotal.value = 0;
  }
  loading.value = true;
  try {
    const res = await listOrder({ pageNum: pageNum.value, pageSize });
    const rows = (res.rows || []).map(normalizeOrder);
    allOrders.value = reset ? rows : [...allOrders.value, ...rows];
    orderTotal.value = Number(res.total || allOrders.value.length);
  } catch (error) {
    if (!reset && pageNum.value > 1) pageNum.value -= 1;
    message.error(error?.msg || '工单加载失败');
  } finally {
    loading.value = false;
  }
}

async function loadMore() {
  if (loading.value || allOrders.value.length >= orderTotal.value) return;
  pageNum.value += 1;
  await loadOrders();
}

async function openDetail(record) {
  try {
    const res = await getOrderDetail(record.databaseId);
    detailOrder.value = normalizeOrder(res.data || record);
    detailVisible.value = true;
  } catch (error) {
    message.error(error?.msg || '工单详情加载失败');
  }
}

onMounted(() => loadOrders(true));
</script>

<style scoped>
.order-page {
  padding: 16px;
}
.type-filter {
  margin-bottom: 16px;
}
</style>
