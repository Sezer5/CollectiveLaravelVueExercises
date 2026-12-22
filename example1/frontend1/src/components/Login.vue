<template>
  <div>
    <Navbar />
    <div class="col-md-12 mt-4 d-flex justify-content-between">
      <Sidebar />
      <div class="w-100 card mx-2 shadow d-flex">
        <div class="row d-flex justify-content-center">
          <div class="col-md-6 p-3 border m-3 rounded">
            <h4>Login</h4>
            <hr>
            <form @submit.prevent="loginUser()" method="post">
              <RenderValidationErrors :validationErrors="authStore.validationErrors" />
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
                  placeholder="Please enter an password*"
                  v-model="data.password"
                />
              </div>
              <div class="mb-3 text-end">
                <button class="btn btn-dark btn-sm" type="submit">
                  <i class="bi bi-box-arrow-right"></i> Login
                </button>
              </div>
              
            </form>
          </div>
        </div>
      </div>
    </div>
    <Footer />
  </div>
</template>

<script setup>
import Navbar from './layouts/Navbar.vue';
import Sidebar from './layouts/Sidebar.vue';
import Footer from './layouts/Footer.vue';
import { useAuthStore } from '@/stores/useAuthStore.js';
import { useRouter } from 'vue-router';
import { useToast } from 'vue-toastification';
import { onMounted, reactive } from 'vue';
import axios from 'axios';
import { BASE_URL } from '@/helpers/config.js';
import RenderValidationErrors from './layouts/RenderValidationErrors.vue';

const authStore = useAuthStore();
const router = useRouter();
const toast = useToast();

const data = reactive({
  email:"",
  password:""
});

const loginUser = async()=>{
  authStore.isLoading = true
  try {
    const response = await axios.post(`${BASE_URL}/api/user/auth`,data);
    authStore.setUser(response.data.user)
    authStore.setAccessToken(response.data.access_token)
    authStore.setRoles(response.data.user.roles)
    authStore.setLoggedIn()
    toast.success(response.data.message,{
      timeout:2000
    });
    router.push('/');
  } catch (error) {
    if(error.response.status === 422){
      authStore.setValidationErrors(error.response.data.errors);
    }
    if(error.response.status === 401){
      toast.warning(error.response.data.error,{
        timeout:2000
      });
    }
  }finally{
    authStore.isLoading =false
  }
}

onMounted(()=>{
  authStore.clearValidationErrors();
})
</script>

<style scoped>

</style>