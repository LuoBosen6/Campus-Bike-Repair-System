<template>
  <div class="revenue-container">
    <!-- 操作与筛选栏 -->
    <div class="filter-bar">
      <a-space wrap>
        <a-date-picker
          v-model:value="filterStartDate"
          placeholder="开始日期"
          format="YYYY-MM-DD"
          value-format="YYYY-MM-DD"
        />
        <span style="color: rgba(0, 0, 0, 0.45)">至</span>
        <a-date-picker
          v-model:value="filterEndDate"
          placeholder="结束日期"
          format="YYYY-MM-DD"
          value-format="YYYY-MM-DD"
        />
        <a-select v-model:value="filterType" style="width: 160px" placeholder="收益类型">
          <a-select-option value="所有收益类型">所有收益类型</a-select-option>
          <a-select-option value="维修工时费">维修工时费</a-select-option>
          <a-select-option value="配件费用">配件费用</a-select-option>
          <a-select-option value="救援费">救援费</a-select-option>
        </a-select>
        <a-button @click="handleSearch">查询</a-button>
        <a-button @click="handleReset">重置</a-button>
        <a-button type="primary" @click="handleExport">导出</a-button>
      </a-space>
    </div>

    <!-- 数据表格 -->
    <a-table
      :columns="columns"
      :data-source="tableData"
      :pagination="pagination"
      :loading="loading"
      row-key="id"
      @change="handleTableChange"
    >
      <template #bodyCell="{ column, record }">
        <template v-if="column.key === 'type'">
          <a-tag :color="typeColorMap[record.type]">{{ record.type }}</a-tag>
        </template>
        <template v-else-if="column.key === 'amount'">
          <span style="float: right">¥{{ Number(record.amount || 0).toFixed(2) }}</span>
        </template>
        <template v-else-if="column.key === 'status'">
          <a-tag color="green">{{ record.status }}</a-tag>
        </template>
        <template v-else-if="column.key === 'action'">
          <a @click="openDetail(record)">查看详情</a>
        </template>
      </template>
    </a-table>

    <!-- 详情弹窗 -->
    <a-modal v-model:visible="detailVisible" title="收益详情" :footer="null" width="560px">
      <a-descriptions v-if="detailData" :column="1" bordered size="small">
        <a-descriptions-item label="交易流水号">{{ detailData.id }}</a-descriptions-item>
        <a-descriptions-item label="入账金额">
          <span style="font-weight: 600; color: #1890ff">¥{{ Number(detailData.amount || 0).toFixed(2) }}</span>
        </a-descriptions-item>
        <a-descriptions-item label="关联单号及师傅">
          {{ detailData.orderId }} / {{ detailData.repairer }}
        </a-descriptions-item>
        <a-descriptions-item label="收益类型">
          <a-tag :color="typeColorMap[detailData.type]">{{ detailData.type }}</a-tag>
        </a-descriptions-item>
        <a-descriptions-item label="入账时间">{{ detailData.time }}</a-descriptions-item>
      </a-descriptions>

      <a-divider>报修工单明细</a-divider>
      <a-descriptions v-if="detailData?.orderDetail" :column="1" bordered size="small">
        <a-descriptions-item label="报修用户">{{
          detailData.orderDetail.user
        }}</a-descriptions-item>
        <a-descriptions-item label="故障描述">{{
          detailData.orderDetail.description
        }}</a-descriptions-item>
        <a-descriptions-item label="配件费用"
          >¥{{ Number(detailData.orderDetail.partsCost || 0).toFixed(2) }}</a-descriptions-item
        >
        <a-descriptions-item label="工时费"
          >¥{{ Number(detailData.orderDetail.laborCost || 0).toFixed(2) }}</a-descriptions-item
        >
      </a-descriptions>
    </a-modal>
  </div>
</template>

<script>
import { ref, reactive, onMounted } from 'vue';
import { message } from 'ant-design-vue';
import { listRevenue, getRevenueDetail, exportRevenue } from '@/api/repair_shop/revenue';

const typeColorMap = {
  维修工时费: 'blue',
  配件费用: 'green',
  救援费: 'orange',
};

const columns = [
  { title: '流水号', dataIndex: 'id', key: 'id', width: 170 },
  { title: '入账时间', dataIndex: 'time', key: 'time', width: 170 },
  { title: '收益类型', key: 'type', width: 120 },
  {
    title: '关联单号/师傅',
    key: 'orderRepairer',
    width: 190,
    customRender: ({ record }) => record.orderId + ' / ' + record.repairer,
  },
  { title: '金额', key: 'amount', width: 120, align: 'right' },
  { title: '状态', key: 'status', width: 100 },
  { title: '操作', key: 'action', width: 100 },
];

const filterStartDate = ref('');
const filterEndDate = ref('');
const filterType = ref('所有收益类型');

const tableData = ref([]);
const loading = ref(false);
const pagination = reactive({
  current: 1,
  pageSize: 10,
  total: 0,
  showTotal: (total) => `共 ${total} 条`,
  showSizeChanger: true,
});

const detailVisible = ref(false);
const detailData = ref(null);

export default {
  setup() {
    function validateDateRange() {
      if (filterStartDate.value && filterEndDate.value && filterStartDate.value > filterEndDate.value) {
        message.warning('开始日期不能晚于结束日期');
        return false;
      }
      return true;
    }

    function fetchData() {
      if (!validateDateRange()) return;
      loading.value = true;
      const params = {
        type: filterType.value,
        pageNum: pagination.current,
        pageSize: pagination.pageSize,
      };
      if (filterStartDate.value) params.startDate = filterStartDate.value;
      if (filterEndDate.value) params.endDate = filterEndDate.value;
      listRevenue(params)
        .then((res) => {
          tableData.value = res.rows || [];
          pagination.total = res.total || 0;
        })
        .catch((error) => {
          tableData.value = [];
          pagination.total = 0;
          message.error(error?.msg || '收益明细加载失败');
        })
        .finally(() => {
          loading.value = false;
        });
    }

    function handleSearch() {
      pagination.current = 1;
      fetchData();
    }

    function handleReset() {
      filterStartDate.value = '';
      filterEndDate.value = '';
      filterType.value = '所有收益类型';
      pagination.current = 1;
      fetchData();
    }

    function handleTableChange(pag) {
      pagination.current = pag.current;
      pagination.pageSize = pag.pageSize;
      fetchData();
    }

    function handleExport() {
      if (!validateDateRange()) return;
      const params = { type: filterType.value };
      if (filterStartDate.value) params.startDate = filterStartDate.value;
      if (filterEndDate.value) params.endDate = filterEndDate.value;
      exportRevenue(params).catch(() => {});
    }

    function openDetail(record) {
      getRevenueDetail(record.revenueId)
        .then((res) => {
          detailData.value = res.data || {};
          detailVisible.value = true;
        })
        .catch((error) => {
          message.error(error?.msg || '收益详情加载失败');
        });
    }

    onMounted(() => {
      fetchData();
    });

    return {
      typeColorMap,
      columns,
      filterStartDate,
      filterEndDate,
      filterType,
      tableData,
      loading,
      pagination,
      detailVisible,
      detailData,
      handleSearch,
      handleReset,
      handleTableChange,
      handleExport,
      openDetail,
    };
  },
};
</script>

<style scoped lang="less">
.revenue-container {
  padding: 16px;
  .filter-bar {
    margin-bottom: 16px;
  }
}
</style>
