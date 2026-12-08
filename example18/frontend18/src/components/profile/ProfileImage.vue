<template>
  <div class="p-3">
    <Spinner :isLoading="authStore.isLoading" />
    <img :src="`${BASE_URL}/` + authStore.user?.profile_image" class="w-100" />
    <form @submit.prevent="changeProfileImage()" class="d-flex mt-2" action="">
      <input
        type="file"
        class="form-control"
        @change="handleImageChange"
        :key="data.profileImageKey"
      />
      <button class="btn btn-sm btn-dark">
        <i class="bi bi-upload"></i>
      </button>
    </form>
  </div>
</template>

<script setup>
import { BASE_URL, headersConfig } from "@/helpers/config";
import { useAuthstore } from "@/stores/useAuthStore";
import axios from "axios";
import { reactive } from "vue";
import { useToast } from "vue-toastification";
import Spinner from "../layouts/Spinner.vue";

const authStore = useAuthstore();
const toast = useToast();

const data = reactive({
  profileImage: null,
  profileImageKey: 0,
});

const handleImageChange = (event) => {
  data.profileImage = event.target.files[0];
};

const clearInput = () => {
  data.profileImage = null;
  data.profileImageKey += 1;
};

const changeProfileImage = async () => {
  authStore.isLoading = true;
  try {
    const formData = new FormData();
    formData.append("profile_image", data.profileImage);
    formData.append("_method", "PUT");

    const response = await axios.put(
      `${BASE_URL}/api/user/update`,
      formData,
      headersConfig(authStore.access_token, "multipart/form-data")
    );
    authStore.setUser(response.data.user);
    toast.success(response.data.message, {
      timeout: 2000,
    });
    clearInput();
  } catch (error) {
    console.log(error);
  } finally {
    authStore.isLoading = false;
  }
};
</script>

<style scoped>
</style>