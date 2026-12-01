<template>
  <div class="w-100 p-3">
    <Spinner :isLoading="authStore.isLoading" />
    <div class="card">
      <div class="card-header">
        <h3>Profile Information</h3>
      </div>
      <div class="card-body">
        <div class="col-md-4">
          <form @submit.prevent="updateUserInformation()" method="post">
            <div class="mb-3">
              <label for="" class="form-label">Address</label>
              <textarea
                name="address"
                placeholder="Please enter an address"
                class="form-control"
                v-model="data.address"
              ></textarea>
            </div>
            <div class="mb-3">
              <label for="" class="form-label">Country</label>
              <select
                name="countries"
                class="form-select"
                v-model="data.country"
              >
                <option selected disabled>
                  {{ data.country ? data.country : "Please select one" }}
                </option>
                <option
                  :value="country.name"
                  v-for="country in data.countries"
                  :key="country.iso2"
                >
                  {{ country.name }}
                </option>
              </select>
            </div>
            <div class="mb-3">
              <label for="" class="form-label">Zip Code</label>
              <input
                type="text"
                class="form-control"
                aria-describedby="helpId"
                placeholder="Please enter a zip code"
                v-model="data.zip_code"
              />
            </div>
            <div class="mb-3 text-end">
              <button class="btn btn-dark" type="submit">
                <i class="bi bi-arrow-clockwise"></i> Update
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { useAuthStore } from "@/stores/useAuthStore";
import axios from "axios";
import { onMounted, reactive } from "vue";
import Spinner from "../layouts/Spinner.vue";
import { BASE_URL, headersConfig } from "@/helpers/config";

const authStore = useAuthStore();

const data = reactive({
  countries: [],
  address: authStore.user?.address,
  country: authStore.user?.country,
  zip_code: authStore.user?.zip_code,
});

const getCountries = async () => {
  authStore.isLoading = true;
  try {
    const response = await axios.get(
      "https://countriesnow.space/api/v0.1/countries/flag/images"
    );
    data.countries = response.data.data;
  } catch (error) {
    console.log(error);
  } finally {
    authStore.isLoading = false;
  }
};

const updateUserInformation = async () => {
  authStore.isLoading = true;
  try {
    const response = await axios.put(
      `${BASE_URL}/api/user/update`,
      data,
      headersConfig(authStore.access_token)
    );
    authStore.setUser(response.data.user);
  } catch (error) {
    console.log(error);
  } finally {
    authStore.isLoading = false;
  }
};

onMounted(() => {
  getCountries();
});
</script>

<style scoped>
</style>