<template>
  <div>
    <Spinner :isLoading="authStore.isLoading" />
    <!-- Masaüstü Sabit Sidebar (lg ve üzeri) -->
    <aside
      class="d-none d-lg-flex flex-column bg-light-subtle border-end border-light-subtle p-3 vh-100 position-sticky top-0"
      style="width: 260px"
    >
      <a
        href="#"
        class="d-flex align-items-center pb-3 mb-3 link-body-emphasis text-decoration-none border-bottom border-light-subtle"
      >
        <span class="fs-5 fw-semibold">{{ authStore.user?.name }}</span>
      </a>

      <!-- Menü Öğeleri -->
      <ul class="nav nav-pills flex-column mb-auto gap-1">
        <!-- Açılır (Collapse) Alt Menü -->
        <li class="nav-item d-flex justify-content-center mb-3">
          <img
            :src="imageUrl"
            width="160"
            class="border border-black rounded-circle"
          />
        </li>

        <li class="nav-item">
          <hr />
          <div class="d-flex">
            <form
              @submit.prevent="changeProfileImage"
              method="POST"
              class="d-flex"
            >
              <input
                type="file"
                class="form-control"
                @change="handleImageChange"
                :key="data.profileImageKey"
              />
              <button class="btn btn-dark">
                <i class="bi bi-upload"></i>
              </button>
            </form>
          </div>
        </li>
      </ul>
    </aside>
  </div>
</template>

<script setup>
import { BASE_URL, headersConfig } from "@/helpers/config";
import { useAuthStore } from "@/stores/useAuthStore";
import axios from "axios";
import { reactive, ref } from "vue";
import Spinner from "../layouts/Spinner.vue";

const authStore = useAuthStore();

let imageUrl = ref("");

if (!authStore.user?.profile_image) {
  imageUrl =
    "https://cdn.pixabay.com/photo/2023/02/18/11/00/icon-7797704_1280.png";
} else {
  imageUrl = `${BASE_URL}/` + authStore.user?.profile_image;
}

const data = reactive({
  profileImageFile: null,
  profileImageKey: 0,
});

const handleImageChange = (event) => {
  data.profileImageFile = event.target.files[0];
};

const clearInput = () => {
  data.profileImageFile = null;
  data.profileImageKey += 1;
};

const changeProfileImage = async () => {
  authStore.isLoading = true;
  try {
    const formData = new FormData();
    formData.append("profile_image", data.profileImageFile);
    formData.append("_method", "PUT");

    const response = await axios.put(
      `${BASE_URL}/api/user/update`,
      formData,
      headersConfig(authStore.access_token, "multipart/form-data")
    );
    authStore.setUser(response.data.user);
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