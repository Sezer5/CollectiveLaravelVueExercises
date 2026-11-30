<template>
  <div>
    <Navbar />
    <div class="d-flex justify-content-between">
      <Sidebar />
      <ProductList />
    </div>
  </div>
</template>

<script setup>
import Navbar from "./layouts/Navbar.vue";
import Sidebar from "./layouts/Sidebar.vue";
import ProductList from "./product/ProductList.vue";
</script>

<style scoped>
</style>