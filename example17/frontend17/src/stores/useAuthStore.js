import { BASE_URL } from '@/helpers/config'
import axios from 'axios'
import { defineStore } from 'pinia'
import { useToast } from 'vue-toastification'
const toast = useToast();
export const useAuthStore = defineStore('auth', {
  state: () => ({ 
    user:null,
    access_token:"",
    roles:[],
    isLoggedIn:false,
    validationErrors:null,
    isLoading:false
   }),
   persist:{
    storage:sessionStorage,
    enabled:true
   },
  getters: {
    doubleCount: (state) => state.count * 2,
  },
  actions: {
    setUser(user){
      this.user = user
    },
    setAccessToken(token){
      this.access_token = token
    },
    setRoles(roles){
      this.roles = roles
    },
    setIsLoggedIn(){
      this.isLoggedIn = true
    },
    setValidationErrors(error){
      this.validationErrors = error
    },
    clearValidationErrors(){
      this.validationErrors = null
    },
    clearAuth(){
      this.user = null,
      this.access_token = "",
      this.roles = [],
      this.isLoggedIn = false
    }
  },
})