<template>
  <nav class="navbar navbar-expand-lg bg-body-tertiary border border-black shadow">
  <div class="container-fluid">
    <a class="navbar-brand" href="/">Navbar</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarSupportedContent">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item">
          <router-link class="nav-link active" aria-current="page" to="/login">Login</router-link>
        </li>
        <li class="nav-item">
          <router-link class="nav-link active" aria-current="page" to="/register">Register</router-link>
        </li>
        <li class="nav-item">
          <router-link class="nav-link active" aria-current="page" to="/cart"><i class="bi bi-cart-fill"></i> Cart ({{ cartStore.cartItems?.length }})</router-link>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="#">Link</a>
        </li>
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            <i class="bi bi-person-fill"></i> {{ authStore.user?.name }}
          </a>
          <ul class="dropdown-menu">
            <li><a class="dropdown-item" href="#">Action</a></li>
            <li><router-link class="dropdown-item" to="/profile">Profile</router-link></li>
            <li><hr class="dropdown-divider"></li>
            <li><button class="dropdown-item" @click="logoutUser()">Logout</button></li>
          </ul>
        </li>
        <li class="nav-item">
          <a class="nav-link disabled" aria-disabled="true">Disabled</a>
        </li>
      </ul>
      <form class="d-flex" role="search">
        <input class="form-control me-2" type="search" placeholder="Search" aria-label="Search" v-model="productTerm"/>
        <button class="btn btn-outline-success" @click="productStore.getAllProductsByTerm(productTerm)">Search</button>
      </form>
    </div>
  </div>
</nav>
</template>

<script setup>
import { BASE_URL, headersConfig } from '@/helpers/config';
import { useAuthStore } from '@/stores/useAuthStore';
import { useCartStore } from '@/stores/useCartStore';
import { useProductStore } from '@/stores/useProductStore';
import axios from 'axios';
import { onMounted, reactive } from 'vue';
import { useRouter } from 'vue-router';


const authStore = useAuthStore();
const router = useRouter();
const productStore = useProductStore();
const productTerm = reactive("");
const cartStore = useCartStore();

const logoutUser = async() => {
  authStore.isLoading = true
  try {
    const response = await axios.get(`${BASE_URL}/api/user/logout`,headersConfig(authStore.access_token));
    authStore.clearAuth();
    router.push('/login');
  } catch (error) {
    console.log(error);
  }finally{
    authStore.isLoading = false
  }
};

const takeCurrenUser = async() => {
  try {
    const response = await axios.get(`${BASE_URL}/api/user`,headersConfig(authStore.access_token));
    authStore.setUser(response.data.user)
    authStore.setAccessToken(response.data.access_token)
    authStore.setRoles(response.data.user.roles)
    authStore.setLoggedIn()
  } catch (error) {
    console.log(error);
    authStore.clearAuth();
    router.push('/login');
  }
}

onMounted(()=>{
  takeCurrenUser();
})
</script>

<style scoped>

</style>