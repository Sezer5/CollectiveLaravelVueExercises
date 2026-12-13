<template>
  <nav class="navbar navbar-expand-lg bg-body-tertiary border border-2">
    <Spinner :isLoading="authStore.isLoading" />
    <div class="container-fluid">
      <a class="navbar-brand" href="#">Navbar</a>
      <button
        class="navbar-toggler"
        type="button"
        data-bs-toggle="collapse"
        data-bs-target="#navbarSupportedContent"
        aria-controls="navbarSupportedContent"
        aria-expanded="false"
        aria-label="Toggle navigation"
      >
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse" id="navbarSupportedContent">
        <ul class="navbar-nav me-auto mb-2 mb-lg-0">
          <li class="nav-item">
            <a class="nav-link active" aria-current="page" href="/"
              ><i class="bi bi-house"></i> Home</a
            >
          </li>
          <li class="nav-item" v-if="!authStore.isLoggedIn">
            <router-link class="nav-link active" aria-current="page" to="/login"
              ><i class="bi bi-box-arrow-right"></i> Login</router-link
            >
          </li>
          <li class="nav-item" v-if="!authStore.isLoggedIn">
            <router-link
              class="nav-link active"
              aria-current="page"
              to="/register"
              ><i class="bi bi-person-plus"></i> Register</router-link
            >
          </li>
          <li class="nav-item">
            <a class="nav-link" href="#">Link</a>
          </li>
          <li class="nav-item dropdown" v-if="authStore.isLoggedIn">
            <a
              class="nav-link dropdown-toggle"
              href="#"
              role="button"
              data-bs-toggle="dropdown"
              aria-expanded="false"
            >
              <i class="bi bi-person-fill"></i> {{ authStore.user?.name }}
            </a>
            <ul class="dropdown-menu">
              <li><a class="dropdown-item" href="#">Action</a></li>
              <li><a class="dropdown-item" href="#">Another action</a></li>
              <li><hr class="dropdown-divider" /></li>
              <li>
                <a class="dropdown-item text-danger" @click="logoutUser()"
                  ><i class="bi bi-box-arrow-left"></i> Logout</a
                >
              </li>
            </ul>
          </li>
          <li class="nav-item">
            <a class="nav-link disabled" aria-disabled="true">Disabled</a>
          </li>
        </ul>
        <form class="d-flex" role="search">
          <input
            class="form-control me-2"
            type="search"
            placeholder="Search"
            aria-label="Search"
          />
          <button class="btn btn-outline-success" type="submit">Search</button>
        </form>
      </div>
    </div>
  </nav>
</template>
<script setup>
import { useAuthStore } from "@/stores/useAuthStore";
import { useRouter } from "vue-router";
import { useToast } from "vue-toastification";
import Spinner from "./Spinner.vue";
import axios from "axios";
import { BASE_URL, headersConfig } from "@/helpers/config";
import { onMounted } from "vue";

const authStore = useAuthStore();
const toast = useToast();
const router = useRouter();

const logoutUser = async () => {
  authStore.isLoading = true;
  try {
    const response = await axios.get(
      `${BASE_URL}/api/user/logout`,
      headersConfig(authStore.access_token)
    );
    authStore.clearAuth();
    toast.warning(response.data.message, {
      timeout: 2000,
    });
    router.push("/login");
  } catch (error) {
    console.log(error);
  } finally {
    authStore.isLoading = false;
  }
};

const takeCurrentUser = async () => {
  try {
    const response = await axios.get(
      `${BASE_URL}/api/user/currentUser`,
      headersConfig(authStore.access_token)
    );

    authStore.setUser(response.data.user);
    authStore.setRoles(response.data.user.roles);
    authStore.setAccessToken(response.data.access_token);
    authStore.setIsLoggedIn();
  } catch (error) {
    authStore.clearAuth();
    toast.warning("Session timeout!", {
      timeout: 2000,
    });
    router.push("/login");
  }
};

onMounted(() => {
  if (authStore.isLoggedIn) {
    takeCurrentUser();
  }
});
</script>
<style scoped>
</style>