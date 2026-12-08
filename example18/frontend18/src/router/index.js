import { useAuthstore } from '@/stores/useAuthStore'
import { createRouter, createWebHistory } from 'vue-router'

function userOnline(){
  const authStore = useAuthstore();
  if(authStore.isLoggedIn){
    return
  }else{
    return '/login'
  }
}

function userOffline(){
  const authStore = useAuthstore();
  if(!authStore.isLoggedIn){
    return
  }else{
    return '/'
  }
}

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path: '/',
      name: 'home',
      component: () => import('@/components/Home.vue'),
    },
    {
      path: '/login',
      name: 'login',
      component: () => import('@/components/Login.vue'),
      beforeEnter:[userOffline]
    },
    {
      path: '/register',
      name: 'register',
      component: () => import('@/components/Register.vue'),
      beforeEnter:[userOffline]
    },
    {
      path: '/profile',
      name: 'profile',
      component: () => import('@/components/profile/Profile.vue'),
      beforeEnter:[userOnline]
    },
    
  ],
})

export default router
