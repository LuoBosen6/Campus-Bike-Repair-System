<template>
  <div class="feedback-page">
    <div class="page-hero">
      <div class="hero-main">
        <div class="hero-copy">
          <h2 class="hero-title">评价与反馈管理</h2>
          <p class="hero-desc">查看用户对维修服务的评价与意见反馈</p>
        </div>
      </div>
      <div class="hero-stats">
        <div class="stat-item">
          <div class="stat-value">{{ reviewData.length }}</div>
          <div class="stat-label">服务评价</div>
        </div>
        <div class="stat-divider" />
        <div class="stat-item">
          <div class="stat-value accent">{{ feedbackTotal }}</div>
          <div class="stat-label">意见反馈</div>
        </div>
      </div>
      <div class="hero-decor" aria-hidden="true" />
    </div>

    <div class="content-card">
      <a-tabs v-model:active-key="activeTab" class="feedback-tabs" @change="onTabChange">
        <a-tab-pane key="review" tab="服务评价">
          <a-table
            :columns="reviewColumns"
            :data-source="reviewData"
            :pagination="false"
            row-key="id"
            :bordered="false"
            class="data-table"
          >
            <template #bodyCell="{ column, record }">
              <template v-if="column.key === 'userName'">
                <div class="user-cell">
                  <span class="user-avatar">{{ (record.userName || '?').charAt(0) }}</span>
                  <span>{{ record.userName }}</span>
                </div>
              </template>
              <template v-else-if="column.key === 'masterName'">
                <a-tag color="processing">{{ record.masterName }}</a-tag>
              </template>
              <template v-else-if="column.key === 'rating'">
                <div class="rating-wrap">
                  <span class="rating-stars">{{ '★'.repeat(record.rating) }}</span>
                  <span class="rating-num">{{ record.rating }}.0</span>
                </div>
              </template>
              <template v-else-if="column.key === 'content'">
                <span class="content-text" :title="record.content">{{ record.content }}</span>
              </template>
              <template v-else-if="column.key === 'action'">
                <a-button
                  type="link"
                  size="small"
                  class="link-btn"
                  @click="openReviewDetail(record)"
                >
                  查看详情
                </a-button>
              </template>
            </template>
          </a-table>
        </a-tab-pane>

        <a-tab-pane key="feedback">
          <template #tab>
            <span class="tab-label">
              意见反馈
              <span v-if="feedbackTotal > 0" class="tab-badge">{{ feedbackTotal }}</span>
            </span>
          </template>

          <a-spin :spinning="feedbackLoading">
            <a-empty
              v-if="!feedbackLoading && feedbackData.length === 0"
              description="暂无意见反馈"
              class="empty-box"
            />
            <a-table
              v-else
              :columns="feedbackColumns"
              :data-source="feedbackData"
              :pagination="feedbackPagination"
              row-key="id"
              :bordered="false"
              table-layout="fixed"
              class="data-table"
              @change="handleFeedbackTableChange"
            >
              <template #bodyCell="{ column, record }">
                <template v-if="column.key === 'userName'">
                  <div class="user-cell">
                    <span class="user-avatar feedback">{{
                      displayUserName(record).charAt(0)
                    }}</span>
                    <span>{{ displayUserName(record) }}</span>
                  </div>
                </template>
                <template v-else-if="column.key === 'phone'">
                  <span class="mono">{{ record.phone || '—' }}</span>
                </template>
                <template v-else-if="column.key === 'content'">
                  <div class="content-cell">
                    <span v-if="record.title" class="content-title">{{ record.title }}</span>
                    <span class="content-text" :title="record.content">{{
                      record.content || '—'
                    }}</span>
                  </div>
                </template>
                <template v-else-if="column.key === 'createTime'">
                  <span class="time-text">{{ formatDateTime(record.createTime) }}</span>
                </template>
                <template v-else-if="column.key === 'action'">
                  <a-button
                    type="link"
                    size="small"
                    class="link-btn"
                    @click="openFeedbackDetail(record)"
                  >
                    查看详情
                  </a-button>
                </template>
              </template>
            </a-table>
          </a-spin>
        </a-tab-pane>
      </a-tabs>
    </div>

    <!-- 服务评价详情 -->
    <a-modal
      v-model:visible="reviewDetailVisible"
      :title="null"
      :footer="null"
      width="520px"
      :body-style="{ padding: 0 }"
    >
      <div v-if="reviewDetail" class="modal-panel">
        <div class="modal-head review">
          <div class="modal-icon">评</div>
          <div>
            <div class="modal-title">评价详情</div>
            <div class="modal-sub">{{ reviewDetail.time }}</div>
          </div>
        </div>
        <div class="modal-body">
          <div class="detail-row">
            <span class="detail-label">评价用户</span>
            <span class="detail-value">{{ reviewDetail.userName }}</span>
          </div>
          <div class="detail-row">
            <span class="detail-label">维修师傅</span>
            <a-tag color="processing">{{ reviewDetail.masterName }}</a-tag>
          </div>
          <div class="detail-row">
            <span class="detail-label">评分</span>
            <span class="rating-stars">{{ '★'.repeat(reviewDetail.rating) }}</span>
            <span class="rating-num">{{ reviewDetail.rating }}.0</span>
          </div>
          <div class="detail-block">
            <span class="detail-label">评价内容</span>
            <p class="detail-content">{{ reviewDetail.content }}</p>
          </div>
        </div>
      </div>
    </a-modal>

    <!-- 意见反馈详情 -->
    <a-modal
      v-model:visible="feedbackDetailVisible"
      :title="null"
      :footer="null"
      width="560px"
      :body-style="{ padding: 0 }"
    >
      <div v-if="feedbackDetail" class="modal-panel">
        <div class="modal-head feedback">
          <div class="modal-icon">馈</div>
          <div>
            <div class="modal-title">{{ feedbackDetail.title || '反馈详情' }}</div>
            <div class="modal-sub">
              <a-tag size="small" color="blue">{{ typeText(feedbackDetail.type) }}</a-tag>
              <span class="modal-time">{{ formatDateTime(feedbackDetail.createTime) }}</span>
            </div>
          </div>
        </div>
        <div class="modal-body">
          <div class="detail-row">
            <span class="detail-label">反馈用户</span>
            <span class="detail-value">{{ displayUserName(feedbackDetail) }}</span>
          </div>
          <div class="detail-row">
            <span class="detail-label">联系方式</span>
            <span class="detail-value mono">{{ feedbackDetail.phone || '—' }}</span>
          </div>
          <div class="detail-block">
            <span class="detail-label">反馈内容</span>
            <p class="detail-content">{{ feedbackDetail.content || '—' }}</p>
          </div>
          <div v-if="hasAttachment(feedbackDetail.img)" class="detail-block">
            <span class="detail-label">附件图片</span>
            <div class="img-list">
              <a-image
                v-for="(url, idx) in parseImages(feedbackDetail.img)"
                :key="idx"
                :src="url"
                :width="80"
                :height="80"
                class="detail-img"
              />
            </div>
          </div>
        </div>
      </div>
    </a-modal>
  </div>
</template>

<script>
import { ref, reactive, onMounted } from 'vue';
import { listFeedback } from '@/api/repair_shop/feedback';
import { listReview } from '@/api/repair_shop/review';

const TYPE_MAP = {
  1: '系统相关',
  2: '功能相关',
  3: '师傅相关',
  4: '其他',
};

export default {
  name: 'RepairFeedback',
  setup() {
    const activeTab = ref('feedback');

    const reviewColumns = [
      { title: '评价用户', key: 'userName', width: 130 },
      { title: '维修师傅', key: 'masterName', width: 110 },
      { title: '评分', key: 'rating', width: 130 },
      { title: '评价内容', key: 'content', ellipsis: true },
      { title: '提交时间', dataIndex: 'time', key: 'time', width: 160 },
      { title: '操作', key: 'action', width: 100, align: 'right' },
    ];
    const reviewData = ref([]);
    const reviewDetailVisible = ref(false);
    const reviewDetail = ref(null);

    const feedbackColumns = [
      { title: '反馈用户', key: 'userName', width: '20%', ellipsis: true },
      { title: '联系方式', key: 'phone', width: '20%', ellipsis: true },
      { title: '反馈内容', key: 'content', width: '20%', ellipsis: true },
      { title: '提交时间', key: 'createTime', width: '20%' },
      { title: '操作', key: 'action', width: '20%', align: 'center' },
    ];
    const feedbackData = ref([]);
    const feedbackLoading = ref(false);
    const feedbackTotal = ref(0);
    const feedbackPagination = reactive({
      current: 1,
      pageSize: 10,
      total: 0,
      showTotal: (total) => `共 ${total} 条`,
      showSizeChanger: true,
    });
    const feedbackDetailVisible = ref(false);
    const feedbackDetail = ref(null);

    const displayUserName = (record) => {
      if (!record) return '—';
      if (record.name) return record.name;
      if (record.userName) return record.userName;
      if (record.userId) return `用户${record.userId}`;
      return '—';
    };

    const typeText = (type) => TYPE_MAP[String(type)] || type || '—';

    const hasAttachment = (img) => img && String(img).trim().length > 0;

    const parseImages = (img) => {
      if (!img) return [];
      return String(img)
        .split(',')
        .map((s) => s.trim())
        .filter(Boolean);
    };

    const formatDateTime = (val) => {
      if (!val) return '—';
      const date = new Date(String(val).replace('T', ' '));
      if (Number.isNaN(date.getTime())) return String(val).replace('T', ' ').slice(0, 19);
      const pad = (n) => String(n).padStart(2, '0');
      return `${date.getFullYear()}-${pad(date.getMonth() + 1)}-${pad(date.getDate())} ${pad(date.getHours())}:${pad(date.getMinutes())}:${pad(date.getSeconds())}`;
    };

    const fetchFeedbackList = async () => {
      feedbackLoading.value = true;
      try {
        const res = await listFeedback({
          pageNum: feedbackPagination.current,
          pageSize: feedbackPagination.pageSize,
        });
        feedbackData.value = res?.rows || [];
        const total = res?.total ?? 0;
        feedbackPagination.total = total;
        feedbackTotal.value = total;
      } catch (e) {
        feedbackData.value = [];
        feedbackPagination.total = 0;
        feedbackTotal.value = 0;
      } finally {
        feedbackLoading.value = false;
      }
    };

    const fetchReviewList = async () => {
      try {
        const res = await listReview({ pageNum: 1, pageSize: 100 });
        reviewData.value = (res.rows || []).map((item) => ({
          ...item,
          id: item.reviewId,
          time: formatDateTime(item.createTime),
        }));
      } catch (e) {
        reviewData.value = [];
      }
    };

    const handleFeedbackTableChange = (pag) => {
      feedbackPagination.current = pag.current;
      feedbackPagination.pageSize = pag.pageSize;
      fetchFeedbackList();
    };

    const onTabChange = (key) => {
      if (key === 'feedback' && !feedbackData.value.length && !feedbackLoading.value) {
        fetchFeedbackList();
      }
    };

    const openReviewDetail = (record) => {
      reviewDetail.value = record;
      reviewDetailVisible.value = true;
    };

    const openFeedbackDetail = (record) => {
      feedbackDetail.value = { ...record };
      feedbackDetailVisible.value = true;
    };

    onMounted(() => {
      fetchFeedbackList();
      fetchReviewList();
    });

    return {
      activeTab,
      reviewColumns,
      reviewData,
      reviewDetailVisible,
      reviewDetail,
      feedbackColumns,
      feedbackData,
      feedbackLoading,
      feedbackTotal,
      feedbackPagination,
      feedbackDetailVisible,
      feedbackDetail,
      displayUserName,
      typeText,
      hasAttachment,
      parseImages,
      formatDateTime,
      handleFeedbackTableChange,
      onTabChange,
      openReviewDetail,
      openFeedbackDetail,
    };
  },
};
</script>

<style scoped lang="less">
.feedback-page {
  --ink: #0f172a;
  --muted: #64748b;
  --line: #e2e8f0;
  padding-bottom: 20px;
}

.page-hero {
  position: relative;
  overflow: hidden;
  border-radius: 14px;
  padding: 20px 24px 16px;
  margin-bottom: 16px;
  background:
    linear-gradient(135deg, rgba(22, 119, 255, 0.1) 0%, rgba(99, 102, 241, 0.08) 50%, #fff 100%),
    linear-gradient(180deg, #f8fafc 0%, #fff 100%);
  border: 1px solid var(--line);
}

.hero-title {
  margin: 0;
  font-size: 20px;
  font-weight: 700;
  color: var(--ink);
}

.hero-desc {
  margin: 4px 0 0;
  font-size: 13px;
  color: var(--muted);
}

.hero-stats {
  margin-top: 16px;
  padding-top: 14px;
  border-top: 1px dashed #cbd5e1;
  display: flex;
  align-items: stretch;
}

.stat-item {
  flex: 1;
  text-align: center;
}

.stat-value {
  font-size: 22px;
  font-weight: 700;
  color: var(--ink);
  line-height: 1.2;

  &.accent {
    color: #1677ff;
  }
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
  right: -40px;
  top: -50px;
  width: 160px;
  height: 160px;
  border-radius: 50%;
  background: radial-gradient(circle, rgba(22, 119, 255, 0.14) 0%, transparent 70%);
  pointer-events: none;
}

.content-card {
  background: #fff;
  border-radius: 14px;
  border: 1px solid var(--line);
  padding: 4px 20px 16px;
  box-shadow: 0 1px 3px rgba(15, 23, 42, 0.04);
}

.feedback-tabs {
  :deep(.ant-tabs-nav) {
    margin-bottom: 12px;

    &::before {
      border-bottom-color: #f1f5f9;
    }
  }

  :deep(.ant-tabs-tab) {
    padding: 12px 4px;
    font-size: 14px;
  }

  :deep(.ant-tabs-tab-active .ant-tabs-tab-btn) {
    font-weight: 600;
    color: #1677ff;
  }

  :deep(.ant-tabs-ink-bar) {
    height: 3px;
    border-radius: 3px;
    background: #1677ff;
  }
}

.tab-label {
  display: inline-flex;
  align-items: center;
  gap: 6px;
}

.tab-badge {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  min-width: 18px;
  height: 18px;
  padding: 0 6px;
  border-radius: 999px;
  background: #e6f4ff;
  color: #1677ff;
  font-size: 12px;
  font-weight: 600;
  line-height: 1;
}

.data-table {
  :deep(.ant-table-thead > tr > th) {
    background: #f8fafc;
    color: #475569;
    font-weight: 600;
    border-bottom: 1px solid #f1f5f9;

    &::before {
      display: none;
    }
  }

  :deep(.ant-table-tbody > tr > td) {
    border-bottom: 1px solid #f8fafc;
    padding: 14px 16px;
  }

  :deep(.ant-table-tbody > tr:hover > td) {
    background: #f8fbff;
  }
}

.user-cell {
  display: flex;
  align-items: center;
  gap: 10px;
}

.user-avatar {
  width: 32px;
  height: 32px;
  border-radius: 10px;
  background: linear-gradient(145deg, #fef3c7, #fde68a);
  color: #b45309;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  font-size: 13px;
  font-weight: 700;
  flex-shrink: 0;

  &.feedback {
    background: linear-gradient(145deg, #e6f4ff, #bae0ff);
    color: #1677ff;
  }
}

.rating-wrap {
  display: flex;
  align-items: center;
  gap: 6px;
}

.rating-stars {
  color: #faad14;
  letter-spacing: 1px;
  font-size: 14px;
}

.rating-num {
  color: #d97706;
  font-weight: 600;
  font-size: 13px;
}

.content-cell {
  display: flex;
  flex-direction: column;
  gap: 2px;
  min-width: 0;
}

.content-title {
  font-weight: 600;
  color: var(--ink);
  font-size: 13px;
}

.content-text {
  color: #64748b;
  font-size: 13px;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.mono {
  font-variant-numeric: tabular-nums;
  letter-spacing: 0.02em;
  color: #334155;
}

.time-text {
  color: #64748b;
  font-size: 13px;
  white-space: nowrap;
}

.link-btn {
  color: #1677ff;
  padding: 0;
}

.empty-box {
  padding: 48px 0;
}

/* Modal */
.modal-panel {
  overflow: hidden;
}

.modal-head {
  display: flex;
  align-items: center;
  gap: 14px;
  padding: 20px 24px;
  border-bottom: 1px solid #f1f5f9;

  &.review {
    background: linear-gradient(180deg, #fffbeb 0%, #fff 100%);
  }

  &.feedback {
    background: linear-gradient(180deg, #eff6ff 0%, #fff 100%);
  }
}

.modal-icon {
  width: 42px;
  height: 42px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #fff;
  font-size: 16px;
  font-weight: 700;
  flex-shrink: 0;
}

.modal-head.review .modal-icon {
  background: linear-gradient(145deg, #fbbf24, #d97706);
  box-shadow: 0 6px 16px rgba(217, 119, 6, 0.25);
}

.modal-head.feedback .modal-icon {
  background: linear-gradient(145deg, #4096ff, #1677ff);
  box-shadow: 0 6px 16px rgba(22, 119, 255, 0.25);
}

.modal-title {
  font-size: 16px;
  font-weight: 700;
  color: var(--ink);
}

.modal-sub {
  margin-top: 4px;
  font-size: 12px;
  color: var(--muted);
  display: flex;
  align-items: center;
  gap: 8px;
}

.modal-time {
  color: #94a3b8;
}

.modal-body {
  padding: 16px 24px 24px;
}

.detail-row {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 10px 0;
  border-bottom: 1px solid #f8fafc;
}

.detail-block {
  padding: 12px 0;
}

.detail-label {
  display: block;
  font-size: 12px;
  color: #94a3b8;
  margin-bottom: 6px;
  min-width: 72px;
  flex-shrink: 0;
}

.detail-row .detail-label {
  margin-bottom: 0;
}

.detail-value {
  color: var(--ink);
  font-size: 14px;
}

.detail-content {
  margin: 0;
  color: #334155;
  font-size: 14px;
  line-height: 1.7;
  background: #f8fafc;
  border-radius: 10px;
  padding: 12px 14px;
}

.img-list {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
}

.detail-img {
  border-radius: 8px;
  object-fit: cover;
  border: 1px solid #e2e8f0;
}
</style>
