<template>
  <div>
    <Navbar />
    <div class="col-md-12 d-flex mt-2">
      <Sidebar />
      <Spinner :isLoading="authStore.isLoading" />
      <div class="w-100 d-flex justify-content-center px-3">
        <div class="col-md-6">
          <div class="card">
            <div class="card-header">
              <h3>Login</h3>
            </div>
            <div class="card-body">
              <RenderValidationErrors
                :validationErrors="authStore.validationErrors"
              />
              <form @submit.prevent="submitForm()" method="post">
                <div class="mb-3">
                  <label for="" class="form-label">E-mail</label>
                  <input
                    type="email"
                    class="form-control"
                    name="email"
                    id="email"
                    aria-describedby="helpId"
                    placeholder="Please enter an e-mail*"
                    v-model="data.email"
                  />
                </div>
                <div class="mb-3">
                  <label for="" class="form-label">Password</label>
                  <input
                    type="password"
                    class="form-control"
                    name="password"
                    id="password"
                    aria-describedby="helpId"
                    placeholder="Please enter a password*"
                    v-model="data.password"
                  />
                </div>
                <div class="mb-3 text-end">
                  <button class="btn btn-dark" type="submit">
                    <i class="bi bi-box-arrow-right"></i> Login
                  </button>
                </div>
              </form>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>
<script setup>
import { onMounted, reactive } from "vue";
import Navbar from "./layouts/Navbar.vue";
import Sidebar from "./layouts/Sidebar.vue";
import Spinner from "./layouts/Spinner.vue";
import { useAuthStore } from "@/stores/useAuthStore.js";
import { useToast } from "vue-toastification";
import RenderValidationErrors from "./layouts/RenderValidationErrors.vue";
import axios from "axios";
import { BASE_URL } from "@/helpers/config.js";
import { useRouter } from "vue-router";

const authStore = useAuthStore();
const toast = useToast();
const router = useRouter();

const data = reactive({
  email: "",
  password: "",
});

const submitForm = async () => {
  authStore.isLoading = true;
  try {
    const response = await axios.post(`${BASE_URL}/api/user/auth`, data);
    authStore.setUser(response.data.user);
    authStore.setRoles(response.data.user.roles);
    authStore.setAccessToken(response.data.access_token);
    authStore.setIsLoggedIn();
    toast.success(response.data.message, {
      timeout: 2000,
    });
    router.push("/");
  } catch (error) {
    if (error.response.status == 422) {
      authStore.setValidationErrors(error.response.data.errors);
    }
    if (error.response.status == 401) {
      toast.warning(error.response.data.error, {
        timeout: 2000,
      });
    }
  } finally {
    authStore.isLoading = false;
  }
};

onMounted(() => {
  authStore.clearValidationErrors();
});
</script>
<style scoped>
</style>