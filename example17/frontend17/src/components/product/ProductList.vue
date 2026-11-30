<template>
  <div class="w-100 mx-3 border p-3 d-flex justify-content-between flex-wrap">
    <Spinner :isLoading="productStore.isLoading" />
    <ProductListItem
      v-for="product in productStore.products"
      :key="product.id"
      :product="product"
    />
  </div>
</template>

<script setup>
import { useProductStore } from "@/stores/useProductStore";
import { onMounted } from "vue";
import Spinner from "../layouts/Spinner.vue";
import ProductListItem from "./ProductListItem.vue";

const productStore = useProductStore();

onMounted(() => {
  productStore.fetchAllProducts();
});
</script>

<style scoped>
</style>