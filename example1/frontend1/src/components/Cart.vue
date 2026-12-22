<template>
  <div>
    <Navbar />
    <div v-if="cartStore.cartItems.length == 0" class="mt-2">
      <div class="alert alert-info">
        <h2>Cart is empty</h2>
      </div>
    </div>
    <div class="card p-3" v-else>
      <div class="table-responsive">
        <table class="table table-bordered">
          <thead>
            <tr class="text-center">
              <th>*</th>
              <th>*</th>
              <th>Name</th>
              <th>Color</th>
              <th>Size</th>
              <th>Price</th>
              <th>Quantity</th>
              <th>SubTotal</th>
              <th>
                <i class="bi bi-trash text-danger" @click="cartStore.deleteCart()"></i>
              </th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="(item,index) in cartStore.cartItems" :key="item.product_id" class="text-center">
              <td>{{ index+=1 }}</td>
              <td><img :src="`${BASE_URL}/`+item.thumbnail" width="60"></td>
              <td>{{ item.name }}</td>
              <td>{{ item.color }}</td>
              <td>{{ item.size }}</td>
              <td>{{ item.price }}</td>
              <td>
                <i class="bi bi-caret-up-fill" @click="cartStore.increaseCartItem({
                  product_id:item.product_id,
                  color:item.color,
                  size:item.size,
                  unique_id:item.unique_id,
                  name:item.name,
                  price:item.price,
                  quantity:item.quantity,
                  maxquantity:item.maxquantity,
                })"></i>
                  {{ item.quantity }}
                <i class="bi bi-caret-down-fill" @click="cartStore.decreaseCartItem({
                  product_id:item.product_id,
                  color:item.color,
                  size:item.size,
                  unique_id:item.unique_id,
                  name:item.name,
                  price:item.price,
                  quantity:item.quantity,
                  maxquantity:item.maxquantity,
                })"></i>
              </td>
              <td>$ {{ item.quantity * item.price }}</td>
              <td>
                <i class="bi bi-trash text-danger" @click="cartStore.deleteCartItem({
                  product_id:item.product_id,
                  color:item.color,
                  size:item.size,
                  unique_id:item.unique_id,
                  name:item.name,
                  price:item.price,
                  quantity:item.quantity,
                  maxquantity:item.maxquantity,
                })"></i>
              </td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>
    <Footer />
  </div>
</template>

<script setup>
import Navbar from './layouts/Navbar.vue';
import Footer from './layouts/Footer.vue';
import { onMounted } from 'vue';
import { useProductStore } from '@/stores/useProductStore.js';
import { useCartStore } from '@/stores/useCartStore.js';
import { BASE_URL } from '@/helpers/config.js';

const productStore = useProductStore();
const cartStore = useCartStore();

onMounted(()=>{
  productStore.getAllProducts();
})
</script>

<style scoped>

</style>