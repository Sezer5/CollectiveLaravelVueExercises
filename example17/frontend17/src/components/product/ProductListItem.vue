<template>
  <div class="card my-2" style="max-width: 320px">
    <img
      :src="`${BASE_URL}/` + product?.thumbnail"
      class="card-img-top"
      alt="Product Image"
    />
    <div class="card-body">
      <h5 class="card-title">{{ product?.name }}</h5>
      <p class="card-text">{{ product?.description }}</p>
      <div class="d-flex justify-content-between align-items-center">
        <span class="h5 mb-0">${{ product?.price }}</span>
        <div>
          <span class="badge bg-info text-black">{{
            product?.category.name
          }}</span>
        </div>
      </div>
      <div class="d-flex justify-content-between align-items-center mt-3">
        <div class="d-flex">
          <div
            v-for="color in product?.colors"
            :key="color.id"
            :style="{
              backgroundColor: color.name,
              width: '10px',
              height: '10px',
              borderRadius: '10px',
              margin: '0px 5px 0px 0px',
            }"
          ></div>
        </div>
        <div>
          <span
            class="badge bg-info text-black mx-1"
            v-for="size in product?.sizes"
            :key="size.id"
            >{{ size.name }}</span
          >
        </div>
      </div>
    </div>
    <div class="card-footer d-flex justify-content-between bg-light">
      <router-link
        class="btn btn-primary btn-sm"
        :to="`/productdetail/` + product.slug"
      >
        <i class="bi bi-eye"></i> View
      </router-link>
      <button class="btn btn-outline-secondary btn-sm">
        <i class="bi bi-heart"></i>
      </button>
    </div>
  </div>
</template>

<script setup>
import { BASE_URL } from "@/helpers/config";

const data = defineProps({
  product: {
    type: Object,
    required: true,
  },
});
</script>

<style scoped>
</style>