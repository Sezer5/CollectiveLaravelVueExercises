<template>
  <div class="card m-2 shadow" style="max-width: 320px">
    <img :src="`${BASE_URL}/`+product.thumbnail" class="card-img-top" alt="Product Image">
    <div class="card-body">
        <h5 class="card-title">{{ product.name }}</h5>
        <p class="card-text">{{ product.description.substr(0,50) }}...(Read More...)</p>
        <div class="d-flex justify-content-between align-items-center">
            <span class="h5 mb-0">$99.99</span>
            <div>
                <i class="bi bi-star-fill text-warning"></i>
                <i class="bi bi-star-fill text-warning"></i>
                <i class="bi bi-star-fill text-warning"></i>
                <i class="bi bi-star-fill text-warning"></i>
                <i class="bi bi-star-half text-warning"></i>
                <small class="text-muted">(4.5)</small>
            </div>
        </div>
    </div>
    <div class="card-footer d-flex justify-content-between bg-light">
        <router-link class="btn btn-primary btn-sm" :to="`/productdetail/`+product.slug"><i class="bi bi-eye"></i> View</router-link>
        <button class="btn btn-outline-secondary btn-sm"><i class="bi bi-heart"></i></button>
    </div>
</div>
</template>

<script setup>
import { BASE_URL } from '@/helpers/config';


const data = defineProps({
  product:{
    type:Object,
    required:true
  }
})

</script>

<style scoped>

</style>