<template>
  <div>
    <Navbar />
    <div class="col-md-12 d-flex justify-content-between">
      <Sidebar />
      <div class="w-100 p-3 shadow ms-2 border border-3">
        <h3>Home</h3>
      </div>
    </div>
  </div>
</template>

<script setup>
import Navbar from "./layouts/Navbar.vue";
import Sidebar from "./layouts/Sidebar.vue";
</script>

<style scoped>
</style>