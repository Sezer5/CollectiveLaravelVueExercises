<template>
  <div>
    <Navbar />
    <Spinner :isLoading="authStore.isLoading" />
    <div class="cold-md-12 d-flex justify-content-center">
      <div class="col-md-4 mt-3">
        <div class="card">
          <div class="card-header">
            <h3>Login</h3>
          </div>
          <div class="card-body">
            <RenderValidationErrors
              :validationErrors="authStore.validationErrors"
            />
            <form @submit.prevent="loginUser()" method="post">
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
                  placeholder="Please enter a password"
                  v-model="data.password"
                />
              </div>
              <div class="mb-3 text-end">
                <button class="btn btn-secondary">Login</button>
              </div>
            </form>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { onMounted, reactive } from "vue";
import Navbar from "./layouts/Navbar.vue";
import { useAuthStore } from "@/stores/useAuthStore.js";
import { useToast } from "vue-toastification";
import { useRouter } from "vue-router";
import RenderValidationErrors from "./layouts/RenderValidationErrors.vue";
import axios from "axios";
import { BASE_URL } from "@/helpers/config.js";
import Spinner from "./layouts/Spinner.vue";

const data = reactive({
  email: "",
  password: "",
});

const authStore = useAuthStore();
const toast = useToast();
const router = useRouter();

const loginUser = async () => {
  authStore.isLoading = true;
  try {
    const response = await axios.post(`${BASE_URL}/api/user/auth`, data);
    authStore.setUser(response.data.user);
    authStore.setAccessToken(response.data.access_token);
    authStore.setRoles(response.data.user.roles);
    authStore.setIsLoggedIn();
    router.push("/");
    toast.success(response.data.message, {
      timeout: 2000,
    });
  } catch (error) {
    if (error.response.status === 422) {
      authStore.setValidationErrors(error.response.data.errors);
    } else if (error.response.status === 401) {
      toast.warning(error.response.data.message, {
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