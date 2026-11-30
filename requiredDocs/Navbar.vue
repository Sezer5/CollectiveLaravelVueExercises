<template>
  <nav
    class="navbar navbar-expand-lg bg-light-subtle border-bottom border-dark-subtle border border-2 mb-2"
  >
    <div class="container">
      <!-- Marka / Logo -->
      <a class="navbar-brand fw-semibold text-body-emphasis" href="#">Markam</a>

      <!-- Mobil Menü Butonu (Hamburger) -->
      <button
        class="navbar-toggler border-0"
        type="button"
        data-bs-toggle="collapse"
        data-bs-target="#mainNavbar"
        aria-controls="mainNavbar"
        aria-expanded="false"
        aria-label="Menüyü Aç/Kapat"
      >
        <span class="navbar-toggler-icon"></span>
      </button>

      <!-- Menü İçeriği -->
      <div class="collapse navbar-collapse" id="mainNavbar">
        <ul class="navbar-nav me-auto mb-2 mb-lg-0">
          <li class="nav-item">
            <a class="nav-link active" aria-current="page" href="#"
              >Ana Sayfa</a
            >
          </li>
          <li class="nav-item">
            <a class="nav-link" href="#">Hakkımızda</a>
          </li>

          <!-- Dropdown Menü -->
          <li class="nav-item dropdown">
            <a
              class="nav-link dropdown-toggle"
              href="#"
              id="servicesDropdown"
              role="button"
              data-bs-toggle="dropdown"
              aria-expanded="false"
            >
              Hizmetlerimiz
            </a>
            <ul
              class="dropdown-menu border-light-subtle shadow-sm"
              aria-labelledby="servicesDropdown"
            >
              <li><a class="dropdown-item" href="#">Web Tasarım</a></li>
              <li><a class="dropdown-item" href="#">Mobil Uygulama</a></li>
              <li><hr class="dropdown-divider" /></li>
              <li><a class="dropdown-item" href="#">SEO & Danışmanlık</a></li>
            </ul>
          </li>

          <li class="nav-item">
            <a class="nav-link" href="#">İletişim</a>
          </li>
        </ul>

        <!-- Arama Formu (Input + Buton) -->
        <form
          class="d-flex me-lg-3 mb-2 mb-lg-0"
          role="search"
          @submit.prevent="handleSearch"
        >
          <div class="input-group input-group-sm">
            <input
              v-model="searchQuery"
              class="form-control bg-body border-secondary-subtle"
              type="search"
              placeholder="Ara..."
              aria-label="Ara"
            />
            <button class="btn btn-outline-secondary" type="submit">Ara</button>
          </div>
        </form>

        <!-- Sağ Taraf Butonları ve Dropdown -->
        <div class="d-flex flex-wrap align-items-center gap-2">
          <button class="btn btn-outline-secondary btn-sm" type="button">
            Giriş Yap
          </button>
          <button class="btn btn-secondary btn-sm" type="button">
            Kayıt Ol
          </button>

          <div class="dropdown">
            <button
              class="btn btn-outline-secondary btn-sm dropdown-toggle"
              type="button"
              id="rightNavbarDropdown"
              data-bs-toggle="dropdown"
              aria-expanded="false"
            >
              Hesap
            </button>
            <ul
              class="dropdown-menu dropdown-menu-lg-end border-light-subtle shadow-sm"
              aria-labelledby="rightNavbarDropdown"
            >
              <li><a class="dropdown-item" href="#">Profilim</a></li>
              <li><a class="dropdown-item" href="#">Ayarlar</a></li>
              <li><hr class="dropdown-divider" /></li>
              <li>
                <a class="dropdown-item text-danger" href="#">Çıkış Yap</a>
              </li>
            </ul>
          </div>
        </div>
      </div>
    </div>
  </nav>
</template>

<script setup>
import { ref } from "vue";

const searchQuery = ref("");

const handleSearch = () => {
  if (!searchQuery.value.trim()) return;
  console.log("Aranan kelime:", searchQuery.value);
};
</script>

<style scoped>
</style>