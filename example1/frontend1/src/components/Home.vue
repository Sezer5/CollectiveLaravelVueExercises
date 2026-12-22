<template>
  <div>
    <Navbar />
    <div class="col-md-12 mt-4 d-flex justify-content-between">
      <Sidebar />
      <Products />
    </div>
    <Footer />
  </div>
</template>

<script setup>
import Navbar from './layouts/Navbar.vue';
import Footer from './layouts/Footer.vue';
import Sidebar from './layouts/Sidebar.vue';
import Products from './Products.vue';
import { onMounted } from 'vue';
import { useProductStore } from '@/stores/useProductStore.js';

const productStore = useProductStore();

onMounted(()=>{
  productStore.getAllProducts();
})
</script>

<style scoped>

</style>