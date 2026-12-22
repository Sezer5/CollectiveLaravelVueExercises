import { defineStore } from 'pinia'

export const useAuthStore = defineStore('auth', {
  state: () => ({ 
    user:null,
    access_token:"",
    roles:[],
    validationErrors:null,
    isLoggedIn:false,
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
    setLoggedIn(){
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