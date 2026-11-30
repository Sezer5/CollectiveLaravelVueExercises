<template>
  <div>
    <!-- Mobil Görünüm İçin Üst Bar -->
    <div
      class="d-lg-none d-flex align-items-center justify-content-between bg-light-subtle border-bottom border-light-subtle px-3 py-2"
    >
      <span class="fw-semibold text-body-emphasis">Panelim</span>
      <button
        class="btn btn-outline-secondary btn-sm"
        type="button"
        data-bs-toggle="offcanvas"
        data-bs-target="#mobileSidebar"
        aria-controls="mobileSidebar"
      >
        Menü
      </button>
    </div>

    <!-- Masaüstü Sabit Sidebar (lg ve üzeri) -->
    <aside
      class="d-none d-lg-flex flex-column bg-light-subtle border-end border-light-subtle p-3 vh-100 position-sticky top-0"
      style="width: 260px"
    >
      <a
        href="#"
        class="d-flex align-items-center pb-3 mb-3 link-body-emphasis text-decoration-none border-bottom border-light-subtle"
      >
        <span class="fs-5 fw-semibold">Panel</span>
      </a>

      <!-- Arama -->
      <form class="mb-3" role="search" @submit.prevent="handleSearch">
        <div class="input-group input-group-sm">
          <input
            v-model="searchQuery"
            type="search"
            class="form-control bg-body border-secondary-subtle"
            placeholder="Menüde ara..."
            aria-label="Ara"
          />
          <button
            class="btn btn-outline-secondary"
            type="submit"
            @click="productStore.fetchProductsByTerm(searchQuery)"
          >
            Ara
          </button>
        </div>
      </form>

      <!-- Menü Öğeleri -->
      <ul class="nav nav-pills flex-column mb-auto gap-1">
        <!-- Açılır (Collapse) Alt Menü -->
        <li class="nav-item">
          <button
            class="nav-link link-body-emphasis w-100 d-flex justify-content-between align-items-center text-start"
            type="button"
            data-bs-toggle="collapse"
            data-bs-target="#categoriesmenu"
            aria-expanded="false"
            aria-controls="categoriesmenu"
          >
            <span>Categories</span>
            <span class="small">&#9662;</span>
          </button>
          <div class="collapse" id="categoriesmenu">
            <ul
              class="btn-toggle-nav list-unstyled fw-normal small ps-3 pt-1 d-flex flex-column gap-1"
            >
              <li
                v-for="category in productStore?.categories"
                :key="category.id"
              >
                <a
                  href="#"
                  class="nav-link link-body-emphasis py-1"
                  @click="productStore.fetchProductsByCategory(category.slug)"
                  >{{ category.name }}</a
                >
              </li>
            </ul>
          </div>
        </li>

        <li class="nav-item">
          <button
            class="nav-link link-body-emphasis w-100 d-flex justify-content-between align-items-center text-start"
            type="button"
            data-bs-toggle="collapse"
            data-bs-target="#colorsmenu"
            aria-expanded="false"
            aria-controls="colorsmenu"
          >
            <span>Colors</span>
            <span class="small">&#9662;</span>
          </button>
          <div class="collapse" id="colorsmenu">
            <ul
              class="btn-toggle-nav list-unstyled fw-normal small ps-3 pt-1 d-flex flex-column gap-1"
            >
              <li v-for="color in productStore?.colors" :key="color.id">
                <a
                  href="#"
                  class="nav-link link-body-emphasis py-1"
                  @click="productStore.fetchProductsByColor(color.slug)"
                  >{{ color.name }}</a
                >
              </li>
            </ul>
          </div>
        </li>

        <li class="nav-item">
          <button
            class="nav-link link-body-emphasis w-100 d-flex justify-content-between align-items-center text-start"
            type="button"
            data-bs-toggle="collapse"
            data-bs-target="#sizesmenu"
            aria-expanded="false"
            aria-controls="sizesmenu"
          >
            <span>Sizes</span>
            <span class="small">&#9662;</span>
          </button>
          <div class="collapse" id="sizesmenu">
            <ul
              class="btn-toggle-nav list-unstyled fw-normal small ps-3 pt-1 d-flex flex-column gap-1"
            >
              <li v-for="size in productStore?.sizes" :key="size.id">
                <a
                  href="#"
                  class="nav-link link-body-emphasis py-1"
                  @click="productStore.fetchProductsBySize(size.slug)"
                  >{{ size.name }}</a
                >
              </li>
            </ul>
          </div>
        </li>
      </ul>

      <hr class="border-light-subtle" />

      <!-- Alt Kullanıcı Dropdown Menüsü -->
      <div class="dropdown">
        <a
          href="#"
          class="d-flex align-items-center justify-content-between link-body-emphasis text-decoration-none dropdown-toggle"
          data-bs-toggle="dropdown"
          aria-expanded="false"
        >
          <span class="fw-medium small">Kullanıcı Hesabı</span>
        </a>
        <ul
          class="dropdown-menu dropdown-menu-end text-small shadow-sm border-light-subtle"
        >
          <li><a class="dropdown-item" href="#">Profil</a></li>
          <li><a class="dropdown-item" href="#">Ayarlar</a></li>
          <li><hr class="dropdown-divider" /></li>
          <li><a class="dropdown-item text-danger" href="#">Çıkış Yap</a></li>
        </ul>
      </div>
    </aside>

    <!-- Mobil Offcanvas Sidebar (lg altı) -->
    <div
      class="offcanvas offcanvas-start bg-light-subtle"
      tabindex="-1"
      id="mobileSidebar"
      aria-labelledby="mobileSidebarLabel"
      style="max-width: 260px"
    >
      <div class="offcanvas-header border-bottom border-light-subtle">
        <h5 class="offcanvas-title fw-semibold" id="mobileSidebarLabel">
          Panelim
        </h5>
        <button
          type="button"
          class="btn-close"
          data-bs-dismiss="offcanvas"
          aria-label="Kapat"
        ></button>
      </div>
      <div class="offcanvas-body d-flex flex-column">
        <form class="mb-3" role="search" @submit.prevent="handleSearch">
          <div class="input-group input-group-sm">
            <input
              v-model="searchQuery"
              type="search"
              class="form-control bg-body border-secondary-subtle"
              placeholder="Menüde ara..."
              aria-label="Ara"
            />
            <button class="btn btn-outline-secondary" type="submit">Ara</button>
          </div>
        </form>

        <ul class="nav nav-pills flex-column mb-auto gap-1">
          <li class="nav-item">
            <a
              href="#"
              class="nav-link active bg-secondary text-white"
              aria-current="page"
            >
              Genel Bakış
            </a>
          </li>
          <li class="nav-item">
            <button
              class="nav-link link-body-emphasis w-100 d-flex justify-content-between align-items-center text-start"
              type="button"
              data-bs-toggle="collapse"
              data-bs-target="#mobileServicesMenu"
              aria-expanded="false"
              aria-controls="mobileServicesMenu"
            >
              <span>Hizmetler</span>
              <span class="small">&#9662;</span>
            </button>
            <div class="collapse" id="mobileServicesMenu">
              <ul
                class="list-unstyled small ps-3 pt-1 d-flex flex-column gap-1"
              >
                <li>
                  <a href="#" class="nav-link link-body-emphasis py-1"
                    >Web Tasarım</a
                  >
                </li>
                <li>
                  <a href="#" class="nav-link link-body-emphasis py-1"
                    >Mobil Uygulama</a
                  >
                </li>
                <li>
                  <a href="#" class="nav-link link-body-emphasis py-1"
                    >SEO & Danışmanlık</a
                  >
                </li>
              </ul>
            </div>
          </li>
          <li class="nav-item">
            <a href="#" class="nav-link link-body-emphasis">Projeler</a>
          </li>
          <li class="nav-item">
            <a href="#" class="nav-link link-body-emphasis">Raporlar</a>
          </li>
        </ul>

        <hr class="border-light-subtle" />

        <div class="dropdown">
          <a
            href="#"
            class="d-flex align-items-center justify-content-between link-body-emphasis text-decoration-none dropdown-toggle"
            data-bs-toggle="dropdown"
            aria-expanded="false"
          >
            <span class="fw-medium small">Kullanıcı Hesabı</span>
          </a>
          <ul class="dropdown-menu text-small shadow-sm border-light-subtle">
            <li><a class="dropdown-item" href="#">Profil</a></li>
            <li><a class="dropdown-item" href="#">Ayarlar</a></li>
            <li><hr class="dropdown-divider" /></li>
            <li><a class="dropdown-item text-danger" href="#">Çıkış Yap</a></li>
          </ul>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { useProductStore } from "@/stores/useProductStore";

const productStore = useProductStore();
</script>
<style scoped>
</style>