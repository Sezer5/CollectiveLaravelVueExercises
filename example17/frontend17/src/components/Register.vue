<template>
  <div>
    <Navbar />
    <div class="cold-md-12 d-flex justify-content-center">
      <div class="col-md-4 mt-3">
        <div class="card">
          <div class="card-header">
            <h3>Register</h3>
          </div>
          <div class="card-body">
            <form method="post">
              <div class="mb-3">
                <label for="" class="form-label">Name</label>
                <input
                  type="text"
                  class="form-control"
                  name="name"
                  id="name"
                  aria-describedby="helpId"
                  placeholder=""
                />
              </div>
              <div class="mb-3">
                <label for="" class="form-label">E-mail</label>
                <input
                  type="text"
                  class="form-control"
                  name="email"
                  id="email"
                  aria-describedby="helpId"
                  placeholder=""
                />
              </div>
              <div class="mb-3">
                <label for="" class="form-label">Password</label>
                <input
                  type="text"
                  class="form-control"
                  name="password"
                  id="password"
                  aria-describedby="helpId"
                  placeholder=""
                />
              </div>
              <div class="mb-3 text-end">
                <button class="btn btn-secondary">Login</button>
              </div>
            </form>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import Navbar from "./layouts/Navbar.vue";
import Sidebar from "./layouts/Sidebar.vue";
</script>

<style scoped>
</style>