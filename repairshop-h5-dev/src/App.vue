<script setup>
import { onLaunch, onShow } from '@dcloudio/uni-app'
import { checkCurrentPageAuth } from '@/utils/auth'
import { handleAppLaunch } from '@/utils/authGuard'

onLaunch(() => {
  handleAppLaunch()
})

onShow(() => {
  // 处理 H5 刷新、直接打开业务页、token 被清空等场景
  checkCurrentPageAuth()
})
</script>

<style lang="scss">
page {
  font-family: 'PingFang SC', 'Noto Sans SC', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background-color: #F8F8F8;
  color: #1E2939;
}

* {
  box-sizing: border-box;
}
</style>
