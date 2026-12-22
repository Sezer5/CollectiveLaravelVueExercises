<template>
  <div>
    <Spinner :isLoading="productStore.isLoading" />
    <Navbar />
    <div class="col-md-12 d-flex flex-wrap align-items-center justify-content-around mt-3 shadow p-3 border border-1 border-black rounded">

      <div class="col-md-5 text-center">
        <img
          v-if="productStore.productDetail?.thumbnail"
          :src="`${BASE_URL}/${productStore.productDetail.thumbnail}`"
          class="img-fluid rounded"
          width="360"
        >
      </div>

      <div class="col-md-6 p-3">
        <div class="card">
          <div class="card-header">
            <h4 class="mb-0">{{ productStore.productDetail?.name }}</h4>
          </div>
          <div class="card-body">
            <div>
              {{ productStore.productDetail?.description }}
            </div>
            <div class="mt-3 d-flex align-items-center justify-content-between">
              <div>
                <h5 class="mb-0">Colors:</h5>
              </div>
              <div class="d-flex align-items-center flex-wrap gap-2">
                <div
                  v-for="color in productStore.productDetail?.colors"
                  :key="color.id"
                  :style="{
                    width: '30px',
                    height: '30px',
                    backgroundColor: color.name,
                    borderRadius: '30px',
                    border: '1px solid rgba(0,0,0,0.2)'
                  }"
                  class="d-flex justify-content-center align-items-center"
                  @click="data.chosenColor = color.name"
                >
                    <i class="bi bi-check-lg text-white text-lg" v-if="data.chosenColor === color.name"></i>
                </div>
              </div>
            </div>
            <div class="mt-3 d-flex align-items-center justify-content-between">
              <div>
                <h5 class="mb-0">Sizes:</h5>
              </div>
              <div class="d-flex align-items-center flex-wrap gap-1">
                <span
                  v-for="size in productStore.productDetail?.sizes"
                  :key="size.id"
                  :class="size.name === data.chosenSize ? 'badge bg-dark text-white border border-2 border-black p-2' : 'badge bg-light text-black border border-2 border-black p-2' "
                  @click="data.chosenSize = size.name"
                >{{ size.name }}</span>
              </div>
            </div>
            <div class="mt-3 d-flex align-items-center justify-content-between gap-3">
              <div>
                <h5 class="mb-0">Quantity:</h5>
              </div>
              <div class="d-flex align-items-center gap-2">
                <input type="number" class="form-control" v-model="data.chosenQuantity" :max="productStore.productDetail?.quantity" style="width: 90px;">
                <button class="btn btn-dark text-nowrap" :disabled="!data.chosenColor || !data.chosenSize" @click="cartStore.addCartItem({
                  product_id:productStore.productDetail?.id,
                  name:productStore.productDetail?.name,
                  thumbnail:productStore.productDetail?.thumbnail,
                  price:productStore.productDetail?.price,
                  unique_id:makeUniqueId(10),
                  color:data.chosenColor,
                  size:data.chosenSize,
                  quantity:data.chosenQuantity,
                  maxquantity:productStore.productDetail?.quantity,

                })">
                  <i class="bi bi-cart-plus"></i> Add to Cart
                </button>
              </div>
            </div>

          </div>
        </div>
      </div>

    </div>
    <Footer />
  </div>
</template>

<script setup>
import { useRoute } from 'vue-router';
import Navbar from './layouts/Navbar.vue';
import Footer from './layouts/Footer.vue';
import { onMounted, reactive } from 'vue';
import { useProductStore } from '@/stores/useProductStore.js';
import Spinner from './layouts/Spinner.vue';
import { BASE_URL, makeUniqueId } from '@/helpers/config.js';
import { useCartStore } from '@/stores/useCartStore.js';

const productSlug = useRoute().params.slug
const productStore = useProductStore();

const data = reactive({
  chosenColor:"",
  chosenSize:"",
  chosenQuantity:1,

})

const cartStore = useCartStore();

onMounted(() => {
  productStore.getAllProductDetail(productSlug);
})
</script>

<style scoped>

</style>