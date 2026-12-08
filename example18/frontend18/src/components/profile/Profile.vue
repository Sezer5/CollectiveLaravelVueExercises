<template>
  <div>
    <Navbar />
    <div class="col-md-12 d-flex justify-content-between">
      <Sidebar />
      <div class="w-100 p-3 shadow ms-2 border border-3 d-flex">
        <div class="w-50">
          <ProfileImage />
        </div>
        <div class="w-50">
          <ProfileContent />
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import Navbar from "../layouts/Navbar.vue";
import Sidebar from "../layouts/Sidebar.vue";
import ProfileContent from "./ProfileContent.vue";
import ProfileImage from "./ProfileImage.vue";
</script>

<style scoped>
</style>