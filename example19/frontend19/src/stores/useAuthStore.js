import { defineStore } from "pinia";

export const useAuthStore = defineStore('auth', {
  state: () => ({ 
    user:null,
    access_token:"",
    isLoading:false,
    isLoggedIn:false,
    validationErrors:null,
    roles:[]
   }),
  getters: {
    doubleCount: (state) => state.count * 2,
  },
  persist:{
    storage:sessionStorage,
    enabled:true
   },
  actions: {
    
    setUser(user){
        this.user = user
    },
    setRoles(roles){
        this.roles = roles
    },
    setAccessToken(token){
        this.access_token = token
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
        this.isLoggedIn = false,
        this.roles = []
    }
  },
})