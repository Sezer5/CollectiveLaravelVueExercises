<template>
  <div>
    <Navbar />
    <div class="d-flex justify-content-between">
      <ProfileSidebar />
      <ProfileContent />
    </div>
  </div>
</template>

<script setup>
import Navbar from "../layouts/Navbar.vue";
import ProfileContent from "./ProfileContent.vue";
import ProfileSidebar from "./ProfileSidebar.vue";
</script>

<style scoped>
</style>