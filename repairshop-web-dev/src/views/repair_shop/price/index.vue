<template>
  <div class="price-container">
    <!-- 三个 Tab 共用同一份数据与弹窗，activeTab 即后端 type：
         0 服务定价、1 配件库管理、2 救援费配置（切换 Tab 时按新的 type 重新加载列表） -->
    <a-tabs v-model:activeKey="activeTab" @change="handleTabChange">
      <a-tab-pane key="0" tab="服务定价" />
      <a-tab-pane key="1" tab="配件库管理" />
      <a-tab-pane key="2" tab="救援费配置" />
    </a-tabs>

    <div class="toolbar">
      <a-button v-hasPermi="['repair:price:add']" type="primary" @click="openModal(null)">{{ toolbarText }}</a-button>
    </div>

    <!-- 服务定价 / 配件库管理：表格 -->
    <a-table
      v-if="activeTab !== '2'"
      :columns="columns"
      :data-source="dataList"
      :pagination="false"
      row-key="priceId"
      size="middle"
    >
      <template #bodyCell="{ column, record }">
        <template v-if="column.key === 'status'">
          <a-tag :color="isActiveStatus(record.status) ? 'green' : 'red'">
            {{ statusText(record.status) }}
          </a-tag>
        </template>
        <template v-else-if="column.key === 'price' || column.key === 'costPrice' || column.key === 'salePrice'">
          <span v-if="column.key === 'salePrice'">¥{{ formatPrice(record.price) }}</span>
          <span v-else-if="column.key === 'costPrice'">{{ record.costPrice != null ? '¥' + formatPrice(record.costPrice) : '—' }}</span>
          <span v-else>¥{{ formatPrice(record.price) }}</span>
        </template>
        <template v-else-if="column.key === 'stock'">
          <span :class="{ 'stock-warning': record.warningThreshold != null && record.stock < record.warningThreshold }">
            {{ record.stock }}
          </span>
        </template>
        <template v-else-if="column.key === 'warningThreshold'">
          <span>{{ record.warningThreshold != null ? record.warningThreshold : '—' }}</span>
        </template>
        <template v-else-if="column.key === 'action'">
          <a-space>
            <a v-hasPermi="['repair:price:edit']" @click="openModal(record)">编辑</a>
            <a
              v-hasPermi="['repair:price:edit']"
              v-if="activeTab === '0'"
              :style="{ color: isActiveStatus(record.status) ? '#ff4d4f' : '#52c41a' }"
              @click="toggleStatus(record)"
            >
              {{ isActiveStatus(record.status) ? '下架' : '上架' }}
            </a>
            <a v-if="activeTab === '1'" v-hasPermi="['repair:price:edit']" style="color: #1890ff" @click="openRestock(record)">补货</a>
          </a-space>
        </template>
      </template>
    </a-table>

    <!-- 救援费配置：卡片式布局 -->
    <a-row v-if="activeTab === '2'" :gutter="16" class="rescue-grid">
      <a-col :span="8" v-for="item in dataList" :key="item.priceId" style="margin-bottom: 16px">
        <a-card class="rescue-card" hoverable>
          <div class="rescue-header">
            <span class="rescue-name">{{ item.partName }}</span>
            <a-tag :color="isActiveStatus(item.status) ? 'green' : 'default'">
              {{ statusText(item.status) }}
            </a-tag>
          </div>
          <div class="rescue-price">
            <span class="price-num">¥{{ formatPrice(item.price) }}</span>
            <span class="price-unit">/{{ item.unit || '次' }}</span>
          </div>
          <div class="rescue-desc">{{ item.remark || '暂无说明' }}</div>
          <a-button v-hasPermi="['repair:price:edit']" class="rescue-btn" @click="openModal(item)">修改计费规则</a-button>
        </a-card>
      </a-col>
    </a-row>

    <!-- 新增/编辑弹窗 -->
    <a-modal
      v-model:open="modalOpen"
      :title="modalTitle"
      @ok="handleSubmit"
      @cancel="modalOpen = false"
      width="520px"
    >
      <a-form :model="form" layout="vertical">
        <template v-if="activeTab === '0'">
          <a-form-item label="服务项目名称" required>
            <a-input v-model:value="form.partName" placeholder="请输入服务项目名称" />
          </a-form-item>
          <a-form-item label="故障分类">
            <a-input v-model:value="form.partCategory" placeholder="如 轮胎类、刹车类、电池类" />
          </a-form-item>
          <a-form-item label="维修一口价（工时费，¥）" required>
            <a-input-number v-model:value="form.price" :min="0" :precision="2" style="width: 100%" />
          </a-form-item>
          <a-form-item label="状态">
            <a-radio-group v-model:value="form.status">
              <a-radio value="0">上架中</a-radio>
              <a-radio value="1">已下架</a-radio>
            </a-radio-group>
          </a-form-item>
        </template>

        <template v-else-if="activeTab === '1'">
          <a-form-item label="配件名称" required>
            <a-input v-model:value="form.partName" placeholder="请输入配件名称" />
          </a-form-item>
          <a-form-item label="分类">
            <a-input v-model:value="form.partCategory" placeholder="如 电池类、轮胎类、刹车类" />
          </a-form-item>
          <a-form-item label="库存数量">
            <a-input-number v-model:value="form.stock" :min="0" :precision="0" style="width: 100%" />
          </a-form-item>
          <a-form-item label="进价（¥）">
            <a-input-number v-model:value="form.costPrice" :min="0" :precision="2" style="width: 100%" />
          </a-form-item>
          <a-form-item label="统一售价（¥）" required>
            <a-input-number v-model:value="form.price" :min="0" :precision="2" style="width: 100%" />
          </a-form-item>
          <a-form-item label="预警阈值">
            <a-input-number v-model:value="form.warningThreshold" :min="0" :precision="0" style="width: 100%" />
          </a-form-item>
          <a-form-item label="备注">
            <a-textarea v-model:value="form.remark" placeholder="选填" :rows="2" />
          </a-form-item>
        </template>

        <template v-else>
          <a-form-item label="规则名称" required>
            <a-input v-model:value="form.partName" placeholder="如 基础出车费" />
          </a-form-item>
          <a-form-item label="费用（¥）" required>
            <a-input-number v-model:value="form.price" :min="0" :precision="2" style="width: 100%" />
          </a-form-item>
          <a-form-item label="计费单位">
            <a-input v-model:value="form.unit" placeholder="如 次、公里" />
          </a-form-item>
          <a-form-item label="规则说明">
            <a-textarea v-model:value="form.remark" placeholder="如 每次救援服务的基础出勤费用" :rows="2" />
          </a-form-item>
          <a-form-item label="状态">
            <a-radio-group v-model:value="form.status">
              <a-radio value="0">生效中</a-radio>
              <a-radio value="1">未启用</a-radio>
            </a-radio-group>
          </a-form-item>
        </template>
      </a-form>
    </a-modal>

    <!-- 补货弹窗 -->
    <a-modal
      v-model:open="restockOpen"
      title="补货"
      @ok="handleRestock"
      @cancel="restockOpen = false"
      width="420px"
    >
      <a-form layout="vertical">
        <a-form-item label="补货数量">
          <a-input-number v-model:value="restockForm.qty" :min="1" :precision="0" style="width: 100%" />
        </a-form-item>
      </a-form>
    </a-modal>
  </div>
</template>

<script>
import { ref, reactive, computed, onMounted } from 'vue';
import { listPrice, addPrice, updatePrice } from '@/api/repair_shop/price';
import { message } from 'ant-design-vue';

export default {
  name: 'RepairPrice',
  setup() {
    // 当前 Tab，同时作为接口的 type 参数：0 服务定价、1 配件库、2 救援费规则
    const activeTab = ref('0');
    // 三个 Tab 共用同一份列表数据
    const dataList = ref([]);

    // 新增按钮文案随 Tab 变化
    const toolbarText = computed(() => {
      if (activeTab.value === '0') return '新增服务项目';
      if (activeTab.value === '1') return '入库新配件';
      return '新增规则';
    });

    // 弹窗标题：按当前 Tab 的对象名拼接，救援费 Tab 的编辑态用"修改"、其余用"编辑"
    const modalTitle = computed(() => {
      const prefix = activeTab.value === '2' ? (editing.value ? '修改' : '新增') : (editing.value ? '编辑' : '新增');
      if (activeTab.value === '0') return prefix + '服务项目';
      if (activeTab.value === '1') return prefix + '配件';
      return prefix + '计费规则';
    });

    // 表格列定义：Tab 0 用服务定价的列，Tab 1 用配件列（含库存、进价、售价、预警阈值）；
    // Tab 2（救援费配置）走下方卡片布局，不使用 columns
    const columns = computed(() => {
      if (activeTab.value === '0') {
        return [
          { title: '服务项目名称', dataIndex: 'partName', key: 'partName' },
          { title: '故障分类', dataIndex: 'partCategory', key: 'partCategory', width: 130 },
          { title: '维修一口价(工时费, ¥)', dataIndex: 'price', key: 'price', width: 190, align: 'right' },
          { title: '状态', key: 'status', width: 90 },
          { title: '操作', key: 'action', width: 140 },
        ];
      }
      return [
        { title: '配件名称', dataIndex: 'partName', key: 'partName' },
        { title: '分类', dataIndex: 'partCategory', key: 'partCategory', width: 110 },
        { title: '库存数量', dataIndex: 'stock', key: 'stock', width: 90, align: 'right' },
        { title: '进价(¥)', dataIndex: 'costPrice', key: 'costPrice', width: 110, align: 'right' },
        { title: '统一售价(¥)', dataIndex: 'price', key: 'salePrice', width: 120, align: 'right' },
        { title: '预警阈值', dataIndex: 'warningThreshold', key: 'warningThreshold', width: 90, align: 'right' },
        { title: '操作', key: 'action', width: 130 },
      ];
    });

    const modalOpen = ref(false);
    // 正在编辑的记录，null 表示新增
    const editing = ref(null);
    // 新增/编辑表单：三个 Tab 共用一个表单对象，弹窗内按 Tab 显示各自的字段
    const form = reactive({
      partName: '',
      partCategory: '',
      price: null,
      unit: '',
      stock: 0,
      costPrice: null,
      warningThreshold: null,
      remark: '',
      status: '0',
    });

    // 补货（仅配件库 Tab 使用）：目标记录存在 restockTarget，表单只收集补货数量
    const restockOpen = ref(false);
    const restockTarget = ref(null);
    const restockForm = reactive({ qty: 1 });

    // 状态判定：后端 status 约定 "0"=上架/生效、"1"=下架/未启用；
    // 这里额外兼容中文与英文的历史取值，空值按"上架中"处理
    function isActiveStatus(s) {
      return ['0', '上架中', '生效中', '正常', 'open', '生效'].includes(String(s ?? '0'));
    }

    // 状态文案：同一个 status 在服务/配件 Tab 显示"上架中/已下架"，救援费 Tab 显示"生效中/未启用"
    function statusText(s) {
      const active = isActiveStatus(s);
      if (activeTab.value === '2') return active ? '生效中' : '未启用';
      return active ? '上架中' : '已下架';
    }

    // 金额展示：空值按 0.00 处理，统一保留两位小数
    function formatPrice(v) {
      if (v == null || v === '') return '0.00';
      return Number(v).toFixed(2);
    }

    // 按当前 Tab 拉取列表：只传 type，接口不返回分页信息，这里一次性取回后全量渲染
    async function loadData() {
      const res = await listPrice({ type: activeTab.value });
      dataList.value = res.rows || [];
    }

    // 切换 Tab：先关掉可能打开着的弹窗，再按新的 type 重新加载
    function handleTabChange() {
      modalOpen.value = false;
      loadData();
    }

    // 打开弹窗：传记录为编辑态（逐字段回显，状态归一成 '0'/'1'），传 null 为新增态（重置为默认值）
    function openModal(record) {
      editing.value = record;
      if (record) {
        form.partName = record.partName || '';
        form.partCategory = record.partCategory || '';
        form.price = record.price;
        form.unit = record.unit || '';
        form.stock = record.stock ?? 0;
        form.costPrice = record.costPrice ?? null;
        form.warningThreshold = record.warningThreshold ?? null;
        form.remark = record.remark || '';
        form.status = isActiveStatus(record.status) ? '0' : '1';
      } else {
        form.partName = '';
        form.partCategory = '';
        form.price = null;
        form.unit = '';
        form.stock = 0;
        form.costPrice = null;
        form.warningThreshold = null;
        form.remark = '';
        form.status = '0';
      }
      modalOpen.value = true;
    }

    // 提交新增/编辑：前端只校验名称与价格；payload 带上当前 Tab 作为 type，编辑态额外带 priceId
    async function handleSubmit() {
      if (!form.partName || form.price == null) {
        message.warning('请填写名称和价格');
        return;
      }
      const payload = { ...form, type: activeTab.value };
      if (editing.value) {
        await updatePrice({ priceId: editing.value.priceId, ...payload });
        message.success('更新成功');
      } else {
        await addPrice(payload);
        message.success('新增成功');
      }
      modalOpen.value = false;
      await loadData();
    }

    // 上架/下架：把状态切成相反值，只提交 priceId + status
    async function toggleStatus(record) {
      const nextStatus = isActiveStatus(record.status) ? '1' : '0';
      await updatePrice({ priceId: record.priceId, status: nextStatus });
      message.success(isActiveStatus(nextStatus) ? '已上架' : '已下架');
      await loadData();
    }

    // 打开补货弹窗，数量每次都重置为 1
    function openRestock(record) {
      restockTarget.value = record;
      restockForm.qty = 1;
      restockOpen.value = true;
    }

    // 提交补货：把"当前库存 + 补货数量"算成新的绝对值提交（后端按绝对值覆盖库存），完成后重新加载列表
    async function handleRestock() {
      const qty = Number(restockForm.qty);
      if (!qty || qty <= 0) {
        message.warning('请输入补货数量');
        return;
      }
      const target = restockTarget.value;
      const newStock = (Number(target.stock) || 0) + qty;
      await updatePrice({ priceId: target.priceId, stock: newStock });
      message.success('补货成功');
      restockOpen.value = false;
      await loadData();
    }

    // 进入页面时按默认 Tab（0 服务定价）加载列表
    onMounted(() => { loadData(); });

    return {
      activeTab,
      dataList,
      toolbarText,
      modalTitle,
      columns,
      modalOpen,
      editing,
      form,
      restockOpen,
      restockForm,
      isActiveStatus,
      statusText,
      formatPrice,
      openModal,
      handleSubmit,
      toggleStatus,
      openRestock,
      handleRestock,
      handleTabChange,
    };
  },
};
</script>

<style scoped>
.price-container {
  padding: 16px;
}
.toolbar {
  margin: 16px 0;
}
.stock-warning {
  color: #ff4d4f;
  font-weight: 600;
}

/* 救援费卡片 */
.rescue-grid {
  margin-top: 8px;
}
.rescue-card {
  border-radius: 8px;
  box-shadow: 0 1px 4px rgba(0, 0, 0, 0.08);
}
.rescue-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 16px;
}
.rescue-name {
  font-size: 15px;
  font-weight: 600;
  color: #1f2329;
}
.rescue-price {
  display: flex;
  align-items: baseline;
  margin-bottom: 8px;
}
.rescue-price .price-num {
  font-size: 28px;
  font-weight: 700;
  color: #1f2329;
}
.rescue-price .price-unit {
  font-size: 14px;
  color: #8f959e;
  margin-left: 4px;
}
.rescue-desc {
  font-size: 13px;
  color: #646a73;
  margin-bottom: 16px;
  min-height: 20px;
}
.rescue-btn {
  width: 100%;
  border-color: #e5e6eb;
  background: #f7f8fa;
  color: #1f2329;
}
</style>
