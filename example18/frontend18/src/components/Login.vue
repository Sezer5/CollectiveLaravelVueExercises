<template>
  <div>
    <Spinner :isLoading="authStore.isLoading" />
    <Navbar />
    <div class="col-md-12 d-flex justify-content-between">
      <Sidebar />
      <div
        class="w-100 p-3 shadow ms-2 border border-3 vh-100 d-flex justify-content-center"
      >
        <div class="col-md-6">
          <div class="card">
            <div class="card-header">
              <h4>Login</h4>
            </div>
            <div class="card-body">
              <RenderValidationErrors
                :validationErrors="authStore.validationErrors"
              />
              <form @submit.prevent="loginUser()" method="POST">
                <div class="mb-3">
                  <label for="" class="form-label">E-mail</label>
                  <input
                    type="text"
                    class="form-control"
                    name=""
                    id=""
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
                    name=""
                    id=""
                    aria-describedby="helpId"
                    placeholder="Please enter a password*"
                    v-model="data.password"
                  />
                </div>
                <div class="mb-3 text-end">
                  <button class="btn btn-outline-dark" type="submit">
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
import { useRouter } from "vue-router";
import { useAuthstore } from "@/stores/useAuthStore.js";
import { useToast } from "vue-toastification";
import RenderValidationErrors from "./layouts/RenderValidationErrors.vue";
import Spinner from "./layouts/Spinner.vue";
import axios from "axios";
import { BASE_URL } from "@/helpers/config.js";

const toast = useToast();
const router = useRouter();
const authStore = useAuthstore();

const data = reactive({
  email: "",
  password: "",
});

const loginUser = async () => {
  authStore.isLoading = true;
  try {
    const response = await axios.post(`${BASE_URL}/api/user/auth`, data);
    authStore.setUser(response.data.user);
    authStore.setToken(response.data.access_token);
    authStore.setRoles(response.data.user.roles);
    authStore.setLoggedIn();
    toast.success(response.data.message, {
      timeout: 2000,
    });
    router.push("/");
  } catch (error) {
    if (error.response.status === 422) {
      authStore.setValidationErrors(error.response.data.errors);
    }
    if (error.response.status === 401) {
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