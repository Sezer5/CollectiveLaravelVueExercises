<template>
  <div class="border-box">
    <Navbar />
    <div class="col-md-12 mt-4 d-flex justify-content-between">
      <Sidebar />
      <div class="w-100 card shadow">
        <div class="col-md-12 d-flex justify-content-around py-3">
          <Profile_image />
          <Profile_info />
        </div>
      </div>
    </div>
    <Footer />
  </div>
</template>

<script setup>
import Navbar from './layouts/Navbar.vue';
import Sidebar from './layouts/Sidebar.vue';
import Footer from './layouts/Footer.vue';
import Profile_image from './Profile_image.vue';
import Profile_info from './Profile_info.vue';

</script>

<style scoped>
.border-box{
  box-sizing: content-box;
}
</style>