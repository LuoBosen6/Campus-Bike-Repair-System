<template>
  <a-tooltip
    v-if="cellText !== '' && cellText != null"
    :title="cellText"
    placement="topLeft"
  >
    <div class="table-cell-content">{{ cellText }}</div>
  </a-tooltip>
  <span v-else>{{ cellText }}</span>
</template>

<script setup>
import { computed } from 'vue';

const props = defineProps({
  column: { type: Object, required: true },
  record: { type: Object, required: true },
});

const cellText = computed(() => {
  const key = props.column.dataIndex ?? props.column.key;
  const val = props.record[key];
  return val === null || val === undefined ? '' : String(val);
});
</script>

<style scoped>
.table-cell-content {
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  max-width: 100%;
  display: block;
}
</style>
