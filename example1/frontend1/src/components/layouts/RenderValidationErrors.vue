<template>
  <div>
    <ul v-for="(errors,index) in data.validationErrors" :key="index" class="listType">
      <li class="alert alert-danger" v-for="(error,index) in errors" :key="index">
        {{ error }}
      </li>
    </ul>
  </div>
</template>

<script setup>
const data = defineProps({
  validationErrors:{
    type:Object,
    required:false
  }
})
</script>

<style scoped>
.listType{
  list-style-type: none;
}
</style>