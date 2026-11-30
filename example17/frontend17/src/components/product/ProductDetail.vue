<template>
  <div>
    <Navbar />
    <Spinner :isLoading="useCartStore.isLoading" />
    <div class="col-md-12 d-flex justify-content-between">
      <div class="col-md-3">
        <img
          :src="`${BASE_URL}/` + productStore?.productDetail?.thumbnail"
          class="w-100"
        />
      </div>
      <div class="col-md-8">
        <div class="card">
          <div class="card-header d-flex justify-content-between">
            <h3>{{ productStore?.productDetail?.name }}</h3>
            <h3>
              <b>$ {{ productStore?.productDetail?.price }}</b>
            </h3>
          </div>
          <div class="card-body">
            <p>
              {{ productStore?.productDetail?.description }}
            </p>
            <div class="mb-4">
              <div class="d-flex justify-content-between">
                <h5>Colors:</h5>
                <div class="d-flex">
                  <div
                    v-for="color in productStore?.productDetail?.colors"
                    :key="color.id"
                    :style="{
                      backgroundColor: color.name,
                      width: '30px',
                      height: '30px',
                      borderRadius: '30px',
                      marginRight: '10px',
                      display: 'flex',
                      justifyContent: 'center',
                      alignItems: 'center',
                      cursor: 'pointer',
                    }"
                    @click="data.chosenColor = color.name"
                  >
                    <i
                      class="bi bi-check-lg text-white fw-bold"
                      v-if="data.chosenColor == color.name"
                    ></i>
                  </div>
                </div>
              </div>
            </div>
            <div class="mb-4">
              <div class="d-flex justify-content-between">
                <h5>Sizes:</h5>
                <div class="d-flex">
                  <span
                    v-for="size in productStore?.productDetail?.sizes"
                    :key="size.id"
                    :class="
                      data.chosenSize == size.name
                        ? 'badge bg-dark text-white border border-2 border-white mx-1'
                        : 'badge bg-light text-black border border-2 border-black mx-1'
                    "
                    style="cursor: pointer"
                    @click="data.chosenSize = size.name"
                    >{{ size.name }}</span
                  >
                </div>
              </div>
            </div>
            <div class="mb-4">
              <div class="d-flex justify-content-between">
                <h5>Quantity:</h5>
                <div class="d-flex">
                  <input
                    type="number"
                    min="1"
                    class="form-control"
                    v-model="data.chosenQuantity"
                  />
                </div>
              </div>
            </div>
            <div class="mb-4 text-end">
              <button
                class="btn btn-primary"
                :disabled="!data.chosenColor || !data.chosenSize"
                type="button"
                @click="
                  cartStore.addProductToCart({
                    unique_id: makeUniqueId(10),
                    product_id: productStore?.productDetail?.id,
                    name: productStore?.productDetail?.name,
                    thumbnail: productStore?.productDetail?.thumbnail,
                    price: productStore?.productDetail?.price,
                    maxquantity: productStore?.productDetail?.quantity,
                    quantity: data.chosenQuantity,
                    color: data.chosenColor,
                    size: data.chosenSize,
                  })
                "
              >
                <i class="bi bi-cart-plus"></i> Add To Cart
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { useRoute } from "vue-router";
import Navbar from "../layouts/Navbar.vue";
import { useProductStore } from "@/stores/useProductStore.js";
import { onMounted, reactive } from "vue";
import { BASE_URL, makeUniqueId } from "@/helpers/config";
import Spinner from "../layouts/Spinner.vue";
import { useCartStore } from "@/stores/useCartStore.js";

const productSlug = useRoute().params.slug;
const productStore = useProductStore();
const cartStore = useCartStore();

const data = reactive({
  chosenColor: null,
  chosenSize: null,
  chosenQuantity: 1,
});

onMounted(() => {
  productStore.fetchProductDetail(productSlug);
});
</script>

<style scoped>
</style>