<template>
  <div class="workbench-container">
    <a-row :gutter="[12, 12]" style="margin-bottom: 15px" class="top-stats">
      <a-col v-for="item in overviewStats" :key="item.label" :span="6">
        <a-card :bordered="false" class="stat-block">
          <div class="num-val" :style="{ color: item.color || '#1890ff' }">{{ item.value }}</div>
          <div class="num-label">{{ item.label }}</div>
        </a-card>
      </a-col>
    </a-row>

    <a-row :gutter="[12, 12]" class="chart-section">
      <a-col :span="8">
        <a-card :bordered="false" class="inner-card" title="访问分布">
          <template #extra>
            <a-radio-group v-model:value="visitDistType" button-style="solid" size="small">
              <a-radio-button value="role">按角色</a-radio-button>
              <a-radio-button value="time">按时段</a-radio-button>
            </a-radio-group>
          </template>
          <div ref="pieChartRef" class="chart-pie"></div>
        </a-card>
      </a-col>
      <a-col :span="16">
        <a-card :bordered="false" class="inner-card" title="访问统计">
          <div ref="barChartRef" class="chart-bar"></div>
        </a-card>
      </a-col>
    </a-row>
  </div>
</template>

<script setup>
import { ref, onMounted, onUnmounted, watch, nextTick } from 'vue';
import { useRouter } from 'vue-router';
import * as echarts from 'echarts';
import { BearJiaIcon } from '@/utils/BearJiaIcon.js';

const router = useRouter();

const overviewStats = ref([
  { label: '系统用户', value: 0, color: '#1890ff' },
  { label: '在线用户', value: 0, color: '#13c2c2' },
  { label: '今日访问', value: 0, color: '#52c41a' },
  { label: '待办事项', value: 0, color: '#faad14' },
]);

const todoColumns = [
  { title: '待办事项名称', dataIndex: 'name', key: 'name' },
  { title: '数量', dataIndex: 'count', key: 'count', width: 80 },
];
const todoList = ref([]);

const shortcuts = ref([
  { label: '用户管理', icon: 'user-outlined', path: '/system/user' },
  { label: '角色管理', icon: 'team-outlined', path: '/system/role' },
  { label: '菜单管理', icon: 'menu-outlined', path: '/system/menu' },
  { label: '部门管理', icon: 'apartment-outlined', path: '/system/dept' },
  { label: '字典管理', icon: 'book-outlined', path: '/system/dict' },
  { label: '参数设置', icon: 'setting-outlined', path: '/system/config' },
  { label: '在线用户', icon: 'cloud-server-outlined', path: '/monitor/online' },
  { label: '操作日志', icon: 'file-text-outlined', path: '/monitor/operlog' },
  { label: '代码生成', icon: 'code-outlined', path: '/tool/gen' },
]);

const visitDistType = ref('role');
const pieChartRef = ref(null);
const barChartRef = ref(null);
let pieChart = null;
let barChart = null;

const pieDataByRole = [
  { value: 0, name: '管理员', itemStyle: { color: '#b37feb' } },
  { value: 0, name: '普通用户', itemStyle: { color: '#69c0ff' } },
];
const pieDataByTime = [
  { value: 480, name: '上午', itemStyle: { color: '#95de64' } },
  { value: 380, name: '下午', itemStyle: { color: '#ffd666' } },
  { value: 300, name: '晚上', itemStyle: { color: '#ff85c2' } },
  { value: 140, name: '凌晨', itemStyle: { color: '#5cdbd3' } },
];

const barDates = ['03-21', '03-22', '03-23', '03-24', '03-25', '03-26', '03-27'];
const barSeriesData = {
  浏览页面: [0, 0, 0, 0, 0, 0, 0],
  登录次数: [0, 0, 0, 0, 0, 0, 0],
  操作次数: [0, 0, 0, 0, 0, 0, 0],
};

function initPieChart() {
  if (!pieChartRef.value) return;
  pieChart = echarts.init(pieChartRef.value);
  updatePieChart();
}

function updatePieChart() {
  if (!pieChart) return;
  const data = visitDistType.value === 'role' ? pieDataByRole : pieDataByTime;
  pieChart.setOption({
    tooltip: { trigger: 'item' },
    legend: { bottom: 0 },
    series: [{
      type: 'pie',
      radius: ['40%', '65%'],
      center: ['50%', '45%'],
      data,
    }],
  });
}

function initBarChart() {
  if (!barChartRef.value) return;
  barChart = echarts.init(barChartRef.value);
  barChart.setOption({
    tooltip: { trigger: 'axis' },
    legend: { top: 0 },
    grid: { left: 40, right: 20, bottom: 30, top: 40 },
    xAxis: { type: 'category', data: barDates },
    yAxis: { type: 'value' },
    series: Object.entries(barSeriesData).map(([name, data]) => ({
      name,
      type: 'bar',
      stack: 'total',
      emphasis: { focus: 'series' },
      data,
    })),
  });
}

function handleResize() {
  pieChart?.resize();
  barChart?.resize();
}

watch(visitDistType, () => updatePieChart());

onMounted(async () => {
  await nextTick();
  initPieChart();
  initBarChart();
  window.addEventListener('resize', handleResize);
});

onUnmounted(() => {
  window.removeEventListener('resize', handleResize);
  pieChart?.dispose();
  barChart?.dispose();
});
</script>

<style scoped lang="less">
.workbench-container {
  padding: 12px;
}

.stat-block {
  text-align: center;

  .num-val {
    font-size: 28px;
    font-weight: 600;
    line-height: 1.2;
  }

  .num-label {
    margin-top: 8px;
    color: rgba(0, 0, 0, 0.45);
  }
}

.inner-card {
  min-height: 280px;
}

.shortcut-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 12px;
}

.shortcut-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 12px 8px;
  border-radius: 8px;
  cursor: pointer;
  transition: background 0.2s;

  &:hover {
    background: rgba(0, 0, 0, 0.04);
  }
}

.shortcut-icon {
  font-size: 22px;
  color: #1677ff;
  margin-bottom: 6px;
}

.shortcut-label {
  font-size: 13px;
  text-align: center;
}

.chart-pie {
  height: 260px;
}

.chart-bar {
  height: 260px;
}
</style>
