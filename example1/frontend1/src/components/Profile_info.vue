<template>
  <div class="col-md-6">
    <div class="card">
      <div class="card-header">
        <h4>Profile</h4>
      </div>
      <Spinner :isLoading="authStore.isLoading"/>
      <div class="card-body">
        <form @submit.prevent="submitUserInformation()" method="post">
          <div class="mb-3">
            <label for="" class="form-label">Address</label>
            <input
              type="text"
              class="form-control"
              name="address"
              id="address"
              aria-describedby="helpId"
              placeholder="Please enter an address*"
              v-model="data.address"
            />
          </div>
          <div class="mb-3">
            <label for="" class="form-label">Country</label>
            <input
              type="text"
              class="form-control"
              name="country"
              id="country"
              aria-describedby="helpId"
              placeholder="Please enter a country*"
              v-model="data.country"
            />
          </div>
          <div class="mb-3">
            <label for="" class="form-label">Zip-code</label>
            <input
              type="text"
              class="form-control"
              name="zip-code"
              id="zip-code"
              aria-describedby="helpId"
              placeholder="Please enter a Zip-code*"
              v-model="data.zip_code"
            />
          </div>
          <div class="mb-3 text-end">
            <button class="btn btn-dark btn-sm" type="submit">
              <i class="bi bi-arrow-clockwise"></i> Update
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup>
import { useAuthStore } from '@/stores/useAuthStore';
import { reactive } from 'vue';
import Spinner from './layouts/Spinner.vue';
import axios from 'axios';
import { BASE_URL, headersConfig } from '@/helpers/config';


const authStore = useAuthStore();

const data = reactive({
  address:authStore.user?.address,
  country:authStore.user?.country,
  zip_code:authStore.user?.zip_code
});

const submitUserInformation = async()=> {
  authStore.isLoading = true
  try {
    const response = await axios.put(`${BASE_URL}/api/user/update`,data,headersConfig(authStore.access_token));
    authStore.setUser(response.data.user)
    authStore.setRoles(response.data.user.roles)
  } catch (error) {
    console.log(error);
  }finally{
    authStore.isLoading = false
  }
}

</script>

<style scoped>

</style>