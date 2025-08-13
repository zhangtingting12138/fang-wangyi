outer\index.js
// ... existing code ...
import { createApp } from 'vue'
import App from '@/App.vue'
import { createPinia } from 'pinia'

const pinia = createPinia()
let appInstance = createApp(App).use(pinia).use(router).mount('#app')

const router = createRouter({
  history: createWebHashHistory(),
  routes
})

// 全局前置守卫
router.beforeEach((to, from, next) => {
  const userStore = useUserStore()
  const requiresAuth = ['/my', '/friend'].includes(to.path)

  if (requiresAuth && !userStore.isLogin.value) {
    // 未登录，跳转到登录页面
    const loginDialog = document.querySelector('.login-item .link')
    if (loginDialog) {
      loginDialog.click()
    }
    next(false)
  } else {
    next()
    // 销毁当前实例并重新创建
    appInstance.unmount()
    appInstance = createApp(App).use(pinia).use(router).mount('#app')
  }
})

export default router