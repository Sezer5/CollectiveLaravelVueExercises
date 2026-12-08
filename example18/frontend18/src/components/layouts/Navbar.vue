<template>
  <nav
    class="navbar navbar-expand-lg bg-body-tertiary border border-3 mb-3 shadow"
  >
    <Spinner :isLoading="authStore.isLoading" />
    <div class="container-fluid">
      <a class="navbar-brand" href="/">Navbar</a>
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
            <a class="nav-link active" aria-current="page" href="/">Home</a>
          </li>
          <li class="nav-item" v-if="!authStore.isLoggedIn">
            <router-link class="nav-link" to="/register">Register</router-link>
          </li>
          <li class="nav-item" v-if="!authStore.isLoggedIn">
            <router-link class="nav-link" to="/login">Login</router-link>
          </li>
          <li class="nav-item dropdown">
            <a
              class="nav-link dropdown-toggle"
              href="#"
              role="button"
              data-bs-toggle="dropdown"
              aria-expanded="false"
            >
              Dropdown
            </a>
            <ul class="dropdown-menu">
              <li><a class="dropdown-item" href="#">Action</a></li>
              <li><a class="dropdown-item" href="#">Another action</a></li>
              <li><hr class="dropdown-divider" /></li>
              <li><a class="dropdown-item" href="#">Something else here</a></li>
            </ul>
          </li>
        </ul>
        <div class="d-flex">
          <form class="d-flex mx-1" role="search">
            <input
              class="form-control me-2"
              type="search"
              placeholder="Search"
              aria-label="Search"
            />
            <button class="btn btn-outline-success" type="submit">
              Search
            </button>
          </form>
          <div v-if="authStore.isLoggedIn">
            <div class="dropdown mx-1">
              <button
                class="btn btn-outline-success dropdown-toggle"
                type="button"
                data-bs-toggle="dropdown"
                aria-expanded="false"
              >
                <i class="bi bi-person-fill"></i> {{ authStore.user?.name }}
              </button>
              <ul class="dropdown-menu dropdown-menu-end">
                <li>
                  <router-link class="dropdown-item" to="/profile"
                    ><i class="bi bi-person"></i> Profile</router-link
                  >
                </li>
                <li>
                  <a
                    class="dropdown-item text-danger"
                    href="#"
                    @click="logoutUser()"
                    ><i class="bi bi-box-arrow-right"></i> Logout</a
                  >
                </li>
              </ul>
            </div>
          </div>
        </div>
      </div>
    </div>
  </nav>
</template>

<script setup>
import { useAuthstore } from "@/stores/useAuthStore";
import Spinner from "./Spinner.vue";
import axios from "axios";
import { BASE_URL, headersConfig } from "@/helpers/config";
import { useRouter } from "vue-router";
import { useToast } from "vue-toastification";
import { onMounted } from "vue";

const authStore = useAuthstore();
const router = useRouter();
const toast = useToast();

const logoutUser = async () => {
  authStore.isLoading = true;
  try {
    const response = await axios.get(
      `${BASE_URL}/api/user/logout`,
      headersConfig(authStore.access_token)
    );
    authStore.clearAuth();
    toast.success("User logged out successfully", {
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
      `${BASE_URL}/api/user`,
      headersConfig(authStore.access_token)
    );
    authStore.setUser(response.data.user);
    authStore.setToken(response.data.access_token);
    authStore.setRoles(response.data.user.roles);
    authStore.setLoggedIn();
  } catch (error) {
    console.log(error);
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