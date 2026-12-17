<template>
  <div class="workbench-container">
    <!-- 统计卡片 -->
    <a-row :gutter="[16, 16]">
      <a-col v-for="item in statCards" :key="item.label" :span="6">
        <a-card :bordered="false" class="stat-card" hoverable>
          <div class="stat-content">
            <div class="stat-icon" :style="{ background: item.bg }">
              <component :is="item.icon" />
            </div>
            <div class="stat-info">
              <div class="stat-value" :style="{ color: item.color }">{{ item.value }}</div>
              <div class="stat-label">{{ item.label }}</div>
            </div>
          </div>
        </a-card>
      </a-col>
    </a-row>

    <!-- 图表第一行：折线图 + 饼图 -->
    <a-row :gutter="[16, 16]" class="chart-row">
      <a-col :span="12">
        <a-card :bordered="false" title="近7天工单量趋势">
          <div ref="lineChartRef" class="chart-box"></div>
        </a-card>
      </a-col>
      <a-col :span="12">
        <a-card :bordered="false" title="故障类型占比">
          <div ref="pieChartRef" class="chart-box"></div>
        </a-card>
      </a-col>
    </a-row>

    <!-- 图表第二行：柱状图 + 排行榜 -->
    <a-row :gutter="[16, 16]" class="chart-row">
      <a-col :span="12">
        <a-card :bordered="false" title="各维修点单量">
          <div ref="barChartRef" class="chart-box"></div>
        </a-card>
      </a-col>
      <a-col :span="12">
        <a-card :bordered="false" title="维修师傅接单排行榜 Top 5">
          <a-table
            :columns="rankColumns"
            :data-source="rankData"
            :pagination="false"
            row-key="rank"
            size="small"
          >
            <template #bodyCell="{ column, record }">
              <template v-if="column.key === 'rank'">
                <span class="rank-badge" :class="'rank-' + record.rank">
                  {{ record.rank }}
                </span>
              </template>
            </template>
          </a-table>
        </a-card>
      </a-col>
    </a-row>
  </div>
</template>

<script>
import { ref, onMounted, onUnmounted, nextTick } from 'vue';
import * as echarts from 'echarts';
import { getDashboardData } from '@/api/repair_shop/workbench';

// 首屏先显示零值，onMounted 后由工作台接口统一回填。
const statCards = ref([
  { label: '今日报修总量', value: 0, color: '#1890ff', bg: 'rgba(24,144,255,0.1)' },
  { label: '今日紧急救援', value: 0, color: '#ff4d4f', bg: 'rgba(255,77,79,0.1)' },
  { label: '待接单', value: 0, color: '#faad14', bg: 'rgba(250,173,20,0.1)' },
  { label: '本月总营收', value: '¥0.00', color: '#52c41a', bg: 'rgba(82,196,26,0.1)' },
]);

const lineData = ref({ days: [], normal: [], rescue: [] });

const pieData = ref([]);

const barData = ref([]);

const rankData = ref([]);

export default {
  setup() {
    const rankColumns = [
      { title: '排名', key: 'rank', width: 60 },
      { title: '姓名', dataIndex: 'name', key: 'name' },
      { title: '所属维修点', dataIndex: 'station', key: 'station' },
      { title: '接单量', dataIndex: 'orders', key: 'orders', width: 80 },
    ];

    // 图表 refs
    const lineChartRef = ref(null);
    const pieChartRef = ref(null);
    const barChartRef = ref(null);
    let lineChart = null;
    let pieChart = null;
    let barChart = null;

    function initLineChart() {
      if (!lineChartRef.value) return;
      lineChart = echarts.init(lineChartRef.value);
      lineChart.setOption({
        tooltip: { trigger: 'axis' },
        legend: { bottom: 0, data: ['常规报修', '紧急救援'] },
        grid: { left: 50, right: 20, top: 20, bottom: 35 },
        xAxis: { type: 'category', data: lineData.value.days, boundaryGap: false },
        yAxis: { type: 'value' },
        series: [
          {
            name: '常规报修',
            type: 'line',
            data: lineData.value.normal,
            smooth: true,
            itemStyle: { color: '#1890ff' },
            areaStyle: { color: 'rgba(24,144,255,0.1)' },
          },
          {
            name: '紧急救援',
            type: 'line',
            data: lineData.value.rescue,
            smooth: true,
            itemStyle: { color: '#ff4d4f' },
            areaStyle: { color: 'rgba(255,77,79,0.08)' },
          },
        ],
      });
    }

    function initPieChart() {
      if (!pieChartRef.value) return;
      pieChart = echarts.init(pieChartRef.value);
      const colors = ['#1890ff', '#52c41a', '#faad14', '#ff4d4f'];
      pieChart.setOption({
        tooltip: { trigger: 'item' },
        legend: { bottom: 0 },
        series: [
          {
            type: 'pie',
            radius: ['45%', '70%'],
            center: ['50%', '45%'],
            data: pieData.value.map((item, idx) => ({
              ...item,
              itemStyle: { color: colors[idx] },
            })),
            label: { show: true, formatter: '{b}\n{d}%' },
          },
        ],
      });
    }

    function initBarChart() {
      if (!barChartRef.value) return;
      barChart = echarts.init(barChartRef.value);
      barChart.setOption({
        tooltip: { trigger: 'axis' },
        grid: { left: 50, right: 20, top: 20, bottom: 30 },
        xAxis: { type: 'category', data: barData.value.map((d) => d.name) },
        yAxis: { type: 'value' },
        series: [
          {
            type: 'bar',
            data: barData.value.map((d) => d.value),
            itemStyle: { color: '#1890ff', borderRadius: [4, 4, 0, 0] },
            barMaxWidth: 50,
          },
        ],
      });
    }

    function handleResize() {
      lineChart?.resize();
      pieChart?.resize();
      barChart?.resize();
    }

    onMounted(async () => {
      const res = await getDashboardData();
      const data = res.data || {};
      const stats = data.stats || {};
      statCards.value[0].value = Number(stats.todayOrders || 0);
      statCards.value[1].value = Number(stats.todayRescue || 0);
      statCards.value[2].value = Number(stats.pendingOrders || 0);
      statCards.value[3].value = `¥${Number(stats.monthRevenue || 0).toFixed(2)}`;
      const trend = data.trend || [];
      lineData.value = {
        days: trend.map((v) => v.day),
        normal: trend.map((v) => Number(v.normal || 0)),
        rescue: trend.map((v) => Number(v.rescue || 0)),
      };
      pieData.value = data.faultDistribution || [];
      barData.value = data.stationDistribution || [];
      rankData.value = (data.ranking || []).map((item, index) => ({ ...item, rank: index + 1 }));
      await nextTick();
      initLineChart();
      initPieChart();
      initBarChart();
      window.addEventListener('resize', handleResize);
    });

    onUnmounted(() => {
      window.removeEventListener('resize', handleResize);
      lineChart?.dispose();
      pieChart?.dispose();
      barChart?.dispose();
    });

    return {
      statCards,
      rankColumns,
      rankData,
      lineChartRef,
      pieChartRef,
      barChartRef,
    };
  },
};
</script>

<style scoped lang="less">
.workbench-container {
  padding: 16px;
}

.stat-card {
  :deep(.ant-card-body) {
    padding: 20px;
  }
}

.stat-content {
  display: flex;
  align-items: center;
  gap: 16px;
}

.stat-icon {
  width: 56px;
  height: 56px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 24px;
  color: #fff;
  flex-shrink: 0;
}

.stat-info {
  flex: 1;
}

.stat-value {
  font-size: 28px;
  font-weight: 700;
  line-height: 1.2;
}

.stat-label {
  margin-top: 4px;
  color: rgba(0, 0, 0, 0.45);
  font-size: 14px;
}

.chart-row {
  margin-top: 16px;
}

.chart-box {
  height: 350px;
}

// 排名徽章
.rank-badge {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 26px;
  height: 26px;
  border-radius: 50%;
  font-size: 12px;
  font-weight: 700;
  color: #fff;
  &.rank-1 {
    background: #ff4d4f;
  }
  &.rank-2 {
    background: #fa8c16;
  }
  &.rank-3 {
    background: #faad14;
  }
  &.rank-4,
  &.rank-5 {
    background: #bfbfbf;
  }
}
</style>
