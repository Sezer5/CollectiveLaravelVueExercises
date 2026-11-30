import { BASE_URL } from '@/helpers/config'
import axios from 'axios'
import { defineStore } from 'pinia'

export const useProductStore = defineStore('product', {
  state: () => ({ 
    products:[],
    categories:[],
    colors:[],
    sizes:[],
    productDetail:null,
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
    async fetchAllProducts() {
      this.isLoading = true
      try {
        const response = await axios.get(`${BASE_URL}/api/products`)
        this.products = response.data.data
        this.categories = response.data.categories
        this.colors = response.data.colors
        this.sizes = response.data.sizes
      } catch (error) {
        console.log(error)
      }finally{
        this.isLoading = false
      }
    },
    async fetchProductsByCategory(category) {
      this.isLoading = true
      try {
        const response = await axios.get(`${BASE_URL}/api/products/${category}/category`)
        this.products = response.data.data
        this.categories = response.data.categories
        this.colors = response.data.colors
        this.sizes = response.data.sizes
      } catch (error) {
        console.log(error)
      }finally{
        this.isLoading = false
      }
    },
    async fetchProductsByColor(color) {
      this.isLoading = true
      try {
        const response = await axios.get(`${BASE_URL}/api/products/${color}/color`)
        this.products = response.data.data
        this.categories = response.data.categories
        this.colors = response.data.colors
        this.sizes = response.data.sizes
      } catch (error) {
        console.log(error)
      }finally{
        this.isLoading = false
      }
    },
    async fetchProductsBySize(size) {
      this.isLoading = true
      try {
        const response = await axios.get(`${BASE_URL}/api/products/${size}/size`)
        this.products = response.data.data
        this.categories = response.data.categories
        this.colors = response.data.colors
        this.sizes = response.data.sizes
      } catch (error) {
        console.log(error)
      }finally{
        this.isLoading = false
      }
    },
    async fetchProductsByTerm(term) {
      this.isLoading = true
      try {
        const response = await axios.get(`${BASE_URL}/api/products/${term}/term`)
        this.products = response.data.data
        this.categories = response.data.categories
        this.colors = response.data.colors
        this.sizes = response.data.sizes
      } catch (error) {
        console.log(error)
      }finally{
        this.isLoading = false
      }
    },
    async fetchProductDetail(product) {
      this.isLoading = true
      try {
        const response = await axios.get(`${BASE_URL}/api/products/${product}/productdetail`)
        this.productDetail = response.data.data
      } catch (error) {
        console.log(error)
      }finally{
        this.isLoading = false
      }
    },
  },
})