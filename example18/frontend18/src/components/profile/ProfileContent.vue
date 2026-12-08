<template>
  <div class="card p-3">
    <Spinner :isLoading="authStore.isLoading" />
    <div class="card-header">
      <h3>Profile Informations</h3>
    </div>
    <div class="card-body">
      <form @submit.prevent="changeProfileInformations()" method="POST">
        <div class="mb-3">
          <label for="" class="form-label">Address</label>
          <input type="text" class="form-control" v-model="data.address" />
        </div>
        <div class="mb-3">
          <label for="" class="form-label">Country</label>
          <input type="text" class="form-control" v-model="data.country" />
        </div>
        <div class="mb-3">
          <label for="" class="form-label">Zip Code</label>
          <input type="text" class="form-control" v-model="data.zip_code" />
        </div>
        <div class="mb-3 text-end">
          <button class="btn btn-dark" type="submit">
            <i class="bi bi-arrow-clockwise"></i> Update
          </button>
        </div>
      </form>
    </div>
  </div>
</template>

<script setup>
import { useAuthstore } from "@/stores/useAuthStore";
import { reactive } from "vue";
import Spinner from "../layouts/Spinner.vue";
import { useToast } from "vue-toastification";
import axios from "axios";
import { BASE_URL, headersConfig } from "@/helpers/config";

const authStore = useAuthstore();
const toast = useToast();

const data = reactive({
  address: authStore.user?.address,
  country: authStore.user?.country,
  zip_code: authStore.user?.zip_code,
});

const changeProfileInformations = async () => {
  authStore.isLoading = true;
  try {
    const response = await axios.put(
      `${BASE_URL}/api/user/update`,
      data,
      headersConfig(authStore.access_token)
    );
    authStore.setUser(response.data.user);
    toast.success(response.data.message, {
      timeout: 2000,
    });
  } catch (error) {
    console.log(error);
  } finally {
    authStore.isLoading = false;
  }
};
</script>

<style scoped>
</style>