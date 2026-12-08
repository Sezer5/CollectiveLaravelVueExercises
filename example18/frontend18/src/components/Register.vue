<template>
  <div>
    <Navbar />
    <div class="col-md-12 d-flex justify-content-between">
      <Sidebar />
      <div
        class="w-100 p-3 shadow ms-2 border border-3 vh-100 d-flex justify-content-center"
      >
        <div class="col-md-6">
          <div class="card">
            <div class="card-header">
              <h4>Register</h4>
            </div>
            <div class="card-body">
              <form action="" method="POST">
                <div class="mb-3">
                  <label for="" class="form-label">Name</label>
                  <input
                    type="text"
                    class="form-control"
                    name=""
                    id=""
                    aria-describedby="helpId"
                    placeholder=""
                  />
                </div>
                <div class="mb-3">
                  <label for="" class="form-label">E-mail</label>
                  <input
                    type="text"
                    class="form-control"
                    name=""
                    id=""
                    aria-describedby="helpId"
                    placeholder=""
                  />
                </div>
                <div class="mb-3">
                  <label for="" class="form-label">Password</label>
                  <input
                    type="text"
                    class="form-control"
                    name=""
                    id=""
                    aria-describedby="helpId"
                    placeholder=""
                  />
                </div>
                <div class="mb-3 text-end">
                  <button class="btn btn-outline-dark">
                    <i class="bi bi-person-plus"></i> Register
                  </button>
                </div>
              </form>
            </div>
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