<template>
  <div>
    <Navbar />
    <div class="d-flex justify-content-between">
      <Sidebar />
      <div class="w-100 p-3">
        <div
          class="alert alert-info text-center"
          v-if="cartStore.cartItems.length == 0"
        >
          <h3>
            <i class="bi bi-exclamation-triangle-fill"></i> Please add an item
            to your cart!
          </h3>
        </div>
        <div class="w-100 p-3" v-else>
          <div class="card">
            <div class="card-header">
              <h3><i class="bi bi-cart"></i> Cart</h3>
            </div>
            <div class="card-body">
              <div class="table-responsive">
                <table class="table table-bordered text-center">
                  <thead>
                    <tr>
                      <th>*</th>
                      <th>*</th>
                      <th>Name</th>
                      <th>Color</th>
                      <th>Size</th>
                      <th>Quantity</th>
                      <th>Price</th>
                      <th>SubTotal</th>
                      <th>
                        <i
                          class="bi bi-trash cpointer text-danger"
                          @click="cartStore.deleteCart"
                        ></i>
                      </th>
                    </tr>
                  </thead>
                  <tbody>
                    <tr
                      v-for="(item, index) in cartStore.cartItems"
                      :key="index"
                    >
                      <td>{{ (index += 1) }}</td>
                      <td>
                        <img
                          :src="`${BASE_URL}/` + item.thumbnail"
                          width="60"
                        />
                      </td>
                      <td>{{ item.name }}</td>
                      <td>{{ item.color }}</td>
                      <td>{{ item.size }}</td>
                      <td>
                        <i
                          class="bi bi-caret-up-fill cpointer"
                          @click="
                            cartStore.incProductQty({
                              name: item.name,
                              unique_id: item.unique_id,
                              product_id: item.product_id,
                              thumbnail: item.thumbnail,
                              price: item.price,
                              maxquantity: item.maxquantity,
                              color: item.color,
                              size: item.size,
                            })
                          "
                        ></i>
                        {{ item.quantity }}
                        <i
                          class="bi bi-caret-down-fill cpointer"
                          @click="
                            cartStore.decProductQty({
                              name: item.name,
                              unique_id: item.unique_id,
                              product_id: item.product_id,
                              thumbnail: item.thumbnail,
                              price: item.price,
                              maxquantity: item.quantity,
                              color: item.color,
                              size: item.size,
                            })
                          "
                        ></i>
                      </td>
                      <td>{{ item.price }}</td>
                      <td>{{ item.price * item.quantity }}</td>
                      <td>
                        <i
                          class="bi bi-trash cpointer"
                          @click="
                            cartStore.deleteProduct({
                              name: item.name,
                              unique_id: item.unique_id,
                              product_id: item.product_id,
                              thumbnail: item.thumbnail,
                              price: item.price,
                              maxquantity: item.quantity,
                              color: item.color,
                              size: item.size,
                            })
                          "
                        ></i>
                      </td>
                    </tr>
                  </tbody>
                </table>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { useCartStore } from "@/stores/useCartStore.js";
import Navbar from "../layouts/Navbar.vue";
import Sidebar from "../layouts/Sidebar.vue";
import { BASE_URL } from "@/helpers/config.js";

const cartStore = useCartStore();
</script>

<style scoped>
.cpointer {
  cursor: pointer;
}
</style>