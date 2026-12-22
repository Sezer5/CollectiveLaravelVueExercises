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
            <form method="post">
              <div class="mb-3">
                <label for="" class="form-label">E-mail</label>
                <input
                  type="email"
                  class="form-control"
                  name="email"
                  id="email"
                  aria-describedby="helpId"
                  placeholder="Please enter an e-mail*"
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
                  placeholder="Please enter an e-mail*"
                />
              </div>
              <div class="mb-3 text-end">
                <button class="btn btn-dark btn-sm">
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
</script>

<style scoped>

</style>