<template>
  <div class="settings-page">
    <a-card title="系统设置" :bordered="false">
      <a-alert
        type="info"
        show-icon
        message="站点基本信息保存到系统参数配置（sys_config），修改后立即生效。"
        style="margin-bottom: 16px"
      />
      <a-form :label-col="{ span: 4 }" :wrapper-col="{ span: 14 }">
        <a-form-item label="站点名称">
          <a-input v-model:value="form.siteName" placeholder="如：校园自行车维修站" />
        </a-form-item>
        <a-form-item label="联系电话">
          <a-input v-model:value="form.contactPhone" placeholder="值班/联系电话" />
        </a-form-item>
        <a-form-item label="工作时间">
          <a-input v-model:value="form.workHours" placeholder="如：09:00-22:00" />
        </a-form-item>
        <a-form-item label="站点地址">
          <a-input v-model:value="form.address" placeholder="站点详细地址" />
        </a-form-item>
        <a-form-item :wrapper-col="{ offset: 4, span: 14 }">
          <a-space>
            <a-button type="primary" :loading="saving" @click="handleSave">保存</a-button>
            <a-button @click="loadSettings">重新加载</a-button>
          </a-space>
        </a-form-item>
      </a-form>
    </a-card>
  </div>
</template>

<script>
import { ref, onMounted } from 'vue';
import { message } from 'ant-design-vue';
import { listConfig, addConfig, updateConfig, refreshCache } from '@/api/system/config';

// 每个字段对应一条 sys_config 记录，键名带前缀便于识别。
const FIELDS = [
  { key: 'siteName', configKey: 'repair.shop.site_name', configName: '修车铺站点名称' },
  { key: 'contactPhone', configKey: 'repair.shop.contact_phone', configName: '修车铺联系电话' },
  { key: 'workHours', configKey: 'repair.shop.work_hours', configName: '修车铺工作时间' },
  { key: 'address', configKey: 'repair.shop.address', configName: '修车铺站点地址' },
];

export default {
  name: 'RepairSettings',
  setup() {
    const form = ref({ siteName: '', contactPhone: '', workHours: '', address: '' });
    const saving = ref(false);
    const existing = ref({});

    async function loadSettings() {
      try {
        const res = await listConfig({ configKey: 'repair.shop.', pageSize: 100 });
        const map = {};
        for (const row of res.rows || []) map[row.configKey] = row;
        existing.value = map;
        for (const field of FIELDS) {
          form.value[field.key] = map[field.configKey]?.configValue || '';
        }
      } catch (error) {
        message.error(error?.msg || '设置加载失败');
      }
    }

    async function handleSave() {
      saving.value = true;
      try {
        for (const field of FIELDS) {
          const value = String(form.value[field.key] ?? '').trim();
          const current = existing.value[field.configKey];
          const payload = {
            configName: field.configName,
            configKey: field.configKey,
            configValue: value,
            configType: 'N',
            remark: '修车铺系统设置',
          };
          if (current?.configId) {
            await updateConfig({ ...payload, configId: current.configId });
          } else {
            await addConfig(payload);
          }
        }
        await refreshCache();
        message.success('设置已保存');
        await loadSettings();
      } catch (error) {
        message.error(error?.msg || '设置保存失败');
      } finally {
        saving.value = false;
      }
    }

    onMounted(loadSettings);

    return { form, saving, loadSettings, handleSave };
  },
};
</script>

<style lang="less" scoped>
.settings-page {
  padding: 16px;
}
</style>
