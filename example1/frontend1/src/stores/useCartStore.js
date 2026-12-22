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
    addCartItem(item){
        const index = this.cartItems.findIndex(product => product.product_id === item.product_id && product.color === item.color && product.size === item.size)
        
        if(index != -1){
            toast.info('Product already exist to your cart',{
                timeout:2000
            });
        }else{
            this.cartItems.push(item);
            toast.success('Product added to your cart',{
                timeout:2000
            });
        }
    },
    increaseCartItem(item){
        const index = this.cartItems.findIndex(product => product.product_id === item.product_id && product.color === item.color && product.size === item.size)
        this.cartItems[index].quantity += 1;
        if(this.cartItems[index].quantity <= item.maxquantity){
            toast.success('Product added to your cart',{
                timeout:2000
            });
        }else{
            this.cartItems[index].quantity -= 1;
            toast.info(`Only ${item.maxquantity} product available`,{
                timeout:2000
            });
        }
    },
    decreaseCartItem(item){
        const index = this.cartItems.findIndex(product => product.product_id === item.product_id && product.color === item.color && product.size === item.size)
        this.cartItems[index].quantity -= 1;
        if(this.cartItems[index].quantity <= 0){
            this.cartItems = this.cartItems.filter(product => product.product_id !== item.product_id && product.color != item.color && product.size !== item.size)
            toast.info('Product deleted to your cart',{
                timeout:2000
            });
        }else{
            toast.info(`Product deleted to your cart`,{
                timeout:2000
            });
        }
    },
    deleteCartItem(item){
        this.cartItems = this.cartItems.filter(product => product.product_id !== item.product_id && product.color != item.color && product.size !== item.size)
            toast.info('Product deleted to your cart',{
                timeout:2000
            });
    },
    deleteCart(){
        this.cartItems = []
            toast.info('Cart items deleted to your cart',{
                timeout:2000
            });
    },
  },
})