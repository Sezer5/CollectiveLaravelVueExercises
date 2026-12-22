<template>
  <div>
    <Navbar />
    <div class="col-md-12 mt-4 d-flex justify-content-between">
      <Sidebar />
    </div>
    <Footer />
  </div>
</template>

<script setup>
import Navbar from './layouts/Navbar.vue';
import Footer from './layouts/Footer.vue';
import Sidebar from './layouts/Sidebar.vue';
</script>

<style scoped>

</style>