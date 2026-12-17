<template>
  <div class="notice-container">
    <!-- 操作栏 -->
    <div class="filter-bar">
      <a-button v-hasPermi="['repair:notice:add']" type="primary" @click="openAdd">发布公告</a-button>
    </div>

    <!-- 数据表格 -->
    <a-table
      :columns="columns"
      :data-source="tableData"
      :pagination="pagination"
      :loading="loading"
      row-key="noticeId"
      @change="handleTableChange"
    >
      <template #bodyCell="{ column, record }">
        <template v-if="column.key === 'category'">
          <a-tag :color="record.category === '优惠活动' ? 'orange' : 'blue'">
            {{ record.category }}
          </a-tag>
        </template>
        <template v-else-if="column.key === 'status'">
          <a-tag :color="record.status === '展示中' ? 'green' : 'red'">
            {{ record.status }}
          </a-tag>
        </template>
        <template v-else-if="column.key === 'action'">
          <a-space>
            <a v-hasPermi="['repair:notice:edit']" @click="openEdit(record)">编辑</a>
            <a-popconfirm v-hasPermi="['repair:notice:remove']"
              title="确认删除该公告？"
              ok-text="确认"
              cancel-text="取消"
              @confirm="handleDelete(record)"
            >
              <a style="color:#ff4d4f">删除</a>
            </a-popconfirm>
          </a-space>
        </template>
      </template>
    </a-table>

    <!-- 新增/编辑弹窗 -->
    <a-modal
      v-model:visible="modalVisible"
      :title="isEdit ? '编辑公告' : '发布公告'"
      :confirm-loading="submitLoading"
      @ok="handleSubmit"
      width="560px"
    >
      <a-form
        ref="formRef"
        :model="formData"
        :label-col="{ span: 4 }"
        :wrapper-col="{ span: 20 }"
      >
        <a-form-item label="公告标题" name="title"
          :rules="[{ required: true, message: '请输入公告标题' }]">
          <a-input v-model:value="formData.title" placeholder="请输入公告标题" />
        </a-form-item>
        <a-form-item label="分类" name="category"
          :rules="[{ required: true, message: '请选择分类' }]">
          <a-select v-model:value="formData.category" placeholder="请选择分类">
            <a-select-option value="优惠活动">优惠活动</a-select-option>
            <a-select-option value="系统通知">系统通知</a-select-option>
          </a-select>
        </a-form-item>
        <a-form-item label="内容" name="content"
          :rules="[{ required: true, message: '请输入公告内容' }]">
          <a-textarea v-model:value="formData.content" :rows="4" placeholder="请输入公告内容" />
        </a-form-item>
        <a-form-item label="状态" name="status"
          :rules="[{ required: true, message: '请选择状态' }]">
          <a-select v-model:value="formData.status" placeholder="请选择状态">
            <a-select-option value="展示中">展示中</a-select-option>
            <a-select-option value="已下架">已下架</a-select-option>
          </a-select>
        </a-form-item>
      </a-form>
    </a-modal>
  </div>
</template>

<script>
import { ref, reactive, onMounted } from 'vue';
import { message } from 'ant-design-vue';
import { listNotice, addNotice, updateNotice, deleteNotice } from '@/api/repair_shop/notice';

const columns = [
  { title: '公告标题', dataIndex: 'title', key: 'title', ellipsis: true },
  { title: '分类', key: 'category', width: 100 },
  { title: '状态', key: 'status', width: 100 },
  { title: '浏览量', dataIndex: 'views', key: 'views', width: 90 },
  { title: '发布时间', dataIndex: 'publishTime', key: 'publishTime', width: 170 },
  { title: '操作', key: 'action', width: 130 },
];

const tableData = ref([]);
const loading = ref(false);
const pagination = reactive({
  current: 1,
  pageSize: 10,
  total: 0,
  showTotal: total => `共 ${total} 条`,
  showSizeChanger: true,
});

const modalVisible = ref(false);
const isEdit = ref(false);
const submitLoading = ref(false);
const formRef = ref(null);
const formData = reactive({
  title: '',
  category: undefined,
  content: '',
  status: undefined,
});
let editingId = null;

export default {
  setup() {
    function fetchData() {
      loading.value = true;
      listNotice({ pageNum: pagination.current, pageSize: pagination.pageSize }).then(res => {
        tableData.value = res.rows;
        pagination.total = res.total;
      }).finally(() => { loading.value = false; });
    }

    function handleTableChange(pag) {
      pagination.current = pag.current;
      pagination.pageSize = pag.pageSize;
      fetchData();
    }

    function resetForm() {
      formData.title = '';
      formData.category = undefined;
      formData.content = '';
      formData.status = undefined;
      editingId = null;
    }

    function openAdd() {
      isEdit.value = false;
      resetForm();
      modalVisible.value = true;
    }

    function openEdit(record) {
      isEdit.value = true;
      editingId = record.noticeId;
      formData.title = record.title;
      formData.category = record.category;
      formData.content = record.content;
      formData.status = record.status;
      modalVisible.value = true;
    }

    function handleSubmit() {
      formRef.value.validate().then(() => {
        submitLoading.value = true;
        const apiCall = isEdit.value
          ? updateNotice({ id: editingId, ...formData })
          : addNotice({ ...formData });
        apiCall.then(() => {
          message.success(isEdit.value ? '编辑成功' : '发布成功');
          modalVisible.value = false;
          fetchData();
        }).finally(() => { submitLoading.value = false; });
      });
    }

    function handleDelete(record) {
      deleteNotice(record.noticeId).then(() => {
        message.success('删除成功');
        fetchData();
      });
    }

    onMounted(() => { fetchData(); });

    return {
      columns, tableData, loading, pagination,
      modalVisible, isEdit, submitLoading,
      formRef, formData,
      handleTableChange, openAdd, openEdit,
      handleSubmit, handleDelete,
    };
  },
};
</script>

<style scoped lang="less">
.notice-container {
  padding: 16px;
  .filter-bar {
    margin-bottom: 16px;
  }
}
</style>
