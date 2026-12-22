import { BASE_URL } from '@/helpers/config'
import axios from 'axios'
import { defineStore } from 'pinia'

export const useProductStore = defineStore('product', {
  state: () => ({ 
    products:[],
    colors:[],
    categories:[],
    sizes:[],
    isLoading:false,
    productDetail:null
   }),
  persist:{
    storage:sessionStorage,
    enabled:true
  },
  getters: {
    doubleCount: (state) => state.count * 2,
  },
  actions: {
    async getAllProducts(){
        this.isLoading = true
        try {
            const response = await axios.get(`${BASE_URL}/api/products`)
            this.products = response.data.data
            this.colors = response.data.colors
            this.sizes = response.data.sizes
            this.categories = response.data.categories

        } catch (error) {
            console.log(error)
        }finally{
            this.isLoading = false
        }
    },
    async getAllProductsByColor(color){
        this.isLoading = true
        try {
            const response = await axios.get(`${BASE_URL}/api/products/${color}/color`)
            this.products = response.data.data
            this.colors = response.data.colors
            this.sizes = response.data.sizes
            this.categories = response.data.categories

        } catch (error) {
            console.log(error)
        }finally{
            this.isLoading = false
        }
    },
    async getAllProductsByCategory(category){
        this.isLoading = true
        try {
            const response = await axios.get(`${BASE_URL}/api/products/${category}/category`)
            this.products = response.data.data
            this.colors = response.data.colors
            this.sizes = response.data.sizes
            this.categories = response.data.categories

        } catch (error) {
            console.log(error)
        }finally{
            this.isLoading = false
        }
    },
    async getAllProductsBySize(size){
        this.isLoading = true
        try {
            const response = await axios.get(`${BASE_URL}/api/products/${size}/size`)
            this.products = response.data.data
            this.colors = response.data.colors
            this.sizes = response.data.sizes
            this.categories = response.data.categories

        } catch (error) {
            console.log(error)
        }finally{
            this.isLoading = false
        }
    },
    async getAllProductsByTerm(term){
        this.isLoading = true
        try {
            const response = await axios.get(`${BASE_URL}/api/products/${term}/term`)
            this.products = response.data.data
            this.colors = response.data.colors
            this.sizes = response.data.sizes
            this.categories = response.data.categories

        } catch (error) {
            console.log(error)
        }finally{
            this.isLoading = false
        }
    },
    async getAllProductDetail(product){
        this.isLoading = true
        try {
            const response = await axios.get(`${BASE_URL}/api/products/${product}/product`)
            this.productDetail = response.data.data
        } catch (error) {
            console.log(error)
        }finally{
            this.isLoading = false
        }
    }
  },
})