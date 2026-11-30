import { BASE_URL } from '@/helpers/config'
import axios from 'axios'
import { defineStore } from 'pinia'
import { useToast } from 'vue-toastification'
const toast = useToast();
export const useCartStore = defineStore('cart', {
  state: () => ({ 
    cartItems:[],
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
    addProductToCart(item) {
      this.isLoading = true
      
      let index = this.cartItems.findIndex(product=> product.color === item.color && product.size === item.size && product.product_id === item.product_id);

      if(index != -1){
        toast.info('Item is already in your cart!',{
          timeout:2000,
        });
      }else{
        this.cartItems.push(item);
        toast.success('Item added to your cart successfully',{
          timeout:2000
        });
      }
      this.isLoading = false
    },

    incProductQty(item) {
      this.isLoading = true
      
      let index = this.cartItems.findIndex(product=> product.color === item.color && product.size === item.size && product.product_id === item.product_id);
      this.cartItems[index].quantity +=1;
      if(this.cartItems[index].quantity <= item.maxquantity){
        toast.success('Item added to your cart successfully',{
          timeout:2000
        });
      }else{
        this.cartItems[index].quantity -=1;
        toast.warning('Item could not add to your cart',{
          timeout:2000
        });
      }
      this.isLoading = false
    },
    decProductQty(item) {
      this.isLoading = true
      
      let index = this.cartItems.findIndex(product=> product.color === item.color && product.size === item.size && product.product_id === item.product_id);
      this.cartItems[index].quantity -=1;
      if(this.cartItems[index].quantity < 1){
        this.cartItems = this.cartItems.filter(product => product.unique_id != item.unique_id)
        toast.warning('Item deleted to your cart',{
          timeout:2000
        });
      }else{
        toast.warning('Item quantity decrease to your cart',{
          timeout:2000
        });
      }
      this.isLoading = false
    },
    deleteProduct(item) {
      this.isLoading = true

      this.cartItems = this.cartItems.filter(product => product.unique_id !== item.unique_id)
      toast.warning('Item deleted to your cart',{
        timeout:2000
        
      });
      this.isLoading = false
    },
    deleteCart() {
      this.isLoading = true

      this.cartItems = []
      toast.warning('Cart deleted!',{
        timeout:2000
        
      });
      this.isLoading = false
    },
  },
})