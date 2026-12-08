import { defineStore } from "pinia";

export const useAuthstore = defineStore('auth',{
    state: () => ({
        user:null,
        access_token:"",
        roles:[],
        isLoggedIn:false,
        isLoading:false,
        validationErrors:null,
    }),
    persist: {
        storage: sessionStorage,
        enabled: true,
    },
    getters:{

    },
    actions:{
        setUser(user){
            this.user = user
        },
        setToken(token){
            this.access_token = token
        },
        setRoles(roles){
            this.roles = roles
        },
        setLoggedIn(){
            this.isLoggedIn = true
        },
        clearLoggedIn(){
            this.isLoggedIn = false
        },
        setValidationErrors(error){
            this.validationErrors = error
        },
        clearValidationErrors(){
            this.validationErrors = null
        },
        clearAuth(){
            this.user=null,
            this.access_token="",
            this.roles = [],
            this.isLoggedIn = false
        }

    }
})