<template>
  <nav
    class="navbar navbar-expand-lg bg-light-subtle border-bottom border-dark-subtle border border-2 mb-2"
  >
    <Spinner :isLoading="authStore.isLoading" />
    <div class="container">
      <!-- Marka / Logo -->
      <a class="navbar-brand fw-semibold text-body-emphasis" href="/">Markam</a>

      <!-- Mobil Menü Butonu (Hamburger) -->
      <button
        class="navbar-toggler border-0"
        type="button"
        data-bs-toggle="collapse"
        data-bs-target="#mainNavbar"
        aria-controls="mainNavbar"
        aria-expanded="false"
        aria-label="Menüyü Aç/Kapat"
      >
        <span class="navbar-toggler-icon"></span>
      </button>

      <!-- Menü İçeriği -->
      <div class="collapse navbar-collapse" id="mainNavbar">
        <ul class="navbar-nav me-auto mb-2 mb-lg-0">
          <li class="nav-item">
            <a class="nav-link active" aria-current="page" href="#"
              ><i class="bi bi-house-fill"></i> Home</a
            >
          </li>
          <li class="nav-item">
            <router-link class="nav-link" to="/cart"
              ><i class="bi bi-cart-plus-fill"></i> Cart ({{
                cartStore.cartItems?.length
              }})</router-link
            >
          </li>

          <!-- Dropdown Menü -->
          <li class="nav-item dropdown">
            <a
              class="nav-link dropdown-toggle"
              href="#"
              id="servicesDropdown"
              role="button"
              data-bs-toggle="dropdown"
              aria-expanded="false"
            >
              Hizmetlerimiz
            </a>
            <ul
              class="dropdown-menu border-light-subtle shadow-sm"
              aria-labelledby="servicesDropdown"
            >
              <li><a class="dropdown-item" href="#">Web Tasarım</a></li>
              <li><a class="dropdown-item" href="#">Mobil Uygulama</a></li>
              <li><hr class="dropdown-divider" /></li>
              <li><a class="dropdown-item" href="#">SEO & Danışmanlık</a></li>
            </ul>
          </li>

          <li class="nav-item">
            <a class="nav-link" href="#">İletişim</a>
          </li>
        </ul>

        <!-- Arama Formu (Input + Buton) -->
        <form
          class="d-flex me-lg-3 mb-2 mb-lg-0"
          role="search"
          @submit.prevent="handleSearch"
        >
          <div class="input-group input-group-sm">
            <input
              v-model="searchQuery"
              class="form-control bg-body border-secondary-subtle"
              type="search"
              placeholder="Ara..."
              aria-label="Ara"
            />
            <button class="btn btn-outline-secondary" type="submit">Ara</button>
          </div>
        </form>

        <!-- Sağ Taraf Butonları ve Dropdown -->
        <div class="d-flex flex-wrap align-items-center gap-2">
          <router-link
            class="btn btn-outline-secondary btn-sm"
            type="button"
            to="/login"
            v-if="!authStore.isLoggedIn"
          >
            Login
          </router-link>
          <router-link
            class="btn btn-outline-secondary btn-sm"
            type="button"
            to="/register"
            v-if="!authStore.isLoggedIn"
          >
            Register
          </router-link>

          <div class="dropdown" v-if="authStore.isLoggedIn">
            <button
              class="btn btn-outline-secondary btn-sm dropdown-toggle"
              type="button"
              id="rightNavbarDropdown"
              data-bs-toggle="dropdown"
              aria-expanded="false"
            >
              <i class="bi bi-person-fill"></i> {{ authStore.user?.name }}
            </button>
            <ul
              class="dropdown-menu dropdown-menu-lg-end border-light-subtle shadow-sm"
              aria-labelledby="rightNavbarDropdown"
            >
              <li>
                <router-link class="dropdown-item" to="/profile"
                  >Profilim</router-link
                >
              </li>
              <li><a class="dropdown-item" href="#">Ayarlar</a></li>
              <li><hr class="dropdown-divider" /></li>
              <li>
                <a
                  class="dropdown-item text-danger cpointer"
                  @click="logoutUser()"
                  >Çıkış Yap</a
                >
              </li>
            </ul>
          </div>
        </div>
      </div>
    </div>
  </nav>
</template>

<script setup>
import { useAuthStore } from "@/stores/useAuthStore";
import { useCartStore } from "@/stores/useCartStore";
import { onMounted, ref } from "vue";
import Spinner from "./Spinner.vue";
import axios from "axios";
import { BASE_URL, headersConfig } from "@/helpers/config";
import { useRouter } from "vue-router";
import { useToast } from "vue-toastification";

const searchQuery = ref("");
const cartStore = useCartStore();
const authStore = useAuthStore();
const router = useRouter();
const toast = useToast();
const handleSearch = () => {
  if (!searchQuery.value.trim()) return;
  console.log("Aranan kelime:", searchQuery.value);
};

const logoutUser = async () => {
  authStore.isLoading = true;
  try {
    const response = await axios.get(
      `${BASE_URL}/api/user/logout`,
      headersConfig(authStore.access_token)
    );
    authStore.clearAuth();
    toast.success("Logged out successfully", {
      timeout: 2000,
    });
    router.push("/login");
  } catch (error) {
    console.log(error);
  } finally {
    authStore.isLoading = false;
  }
};

const currentUser = async () => {
  try {
    const response = await axios.get(
      `${BASE_URL}/api/user`,
      headersConfig(authStore.access_token)
    );
    authStore.setUser(response.data.user);
    authStore.setAccessToken(response.data.access_token);
    authStore.setRoles(response.data.user.roles);
    authStore.setIsLoggedIn();
  } catch (error) {
    logoutUser();
    console.log(error);
  }
};

onMounted(() => {
  currentUser();
});
</script>

<style scoped>
.cpointer {
  cursor: pointer;
}
</style>