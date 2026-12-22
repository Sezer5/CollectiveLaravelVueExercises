<template>
        <div class="col-md-4 px-3">
          <div class="w-100">
              <img :src="authStore.user?.profile_image ? `${BASE_URL}/`+authStore.user?.profile_image : 'https://upload.wikimedia.org/wikipedia/commons/9/99/Sample_User_Icon.png?utm_source=commons.wikimedia.org&utm_campaign=index&utm_content=original'" class="w-100 border">
          </div>
          <div class="w-100">
            <form @submit.prevent="updateUserProfileImage" method="post">
                  <div class="mt-3 d-flex">
                    <input
                      type="file"
                      class="form-control"
                      name="profile_image"
                      id="profile_image"
                      aria-describedby="helpId"
                      placeholder="profile_image"
                      @change="handleImageChange"
                      :key="data.imageKey"
                    />
                    <button class="btn btn-sm btn-dark" type="submit">
                      <i class="bi bi-upload"></i>
                    </button>
                  </div>
                </form>
          </div>
        </div>
</template>

<script setup>
import { BASE_URL, headersConfig } from '@/helpers/config';
import { useAuthStore } from '@/stores/useAuthStore';
import axios from 'axios';
import { onMounted, reactive } from 'vue';


const authStore = useAuthStore();


const data = reactive({
  profile_image:"",
  imageKey:0
});

const handleImageChange = (event) => {
  data.profile_image = event.target.files[0];
}

const clearImageInput = async()=>{
  data.profile_image = "",
  data.imageKey++
}

const updateUserProfileImage = async() => {
  authStore.isLoading = true
  try {
    const formData = new FormData();
    formData.append("profile_image",data.profile_image);
    formData.append("_method","PUT");
    const response = await axios.put(`${BASE_URL}/api/user/update`,formData,headersConfig(authStore.access_token,"multipart/form-data"));
    authStore.setUser(response.data.user);
    authStore.setRoles(response.data.user.roles);
    authStore.setLoggedIn();
    clearImageInput();
  } catch (error) {
    console.log(error);
  }finally{
    authStore.isLoading = false
  }
}

onMounted(()=>{
  let userImage = authStore.user?.profile_image;

  if(!userImage){
    userImage = ''
  }else{
    userImage = `${BASE_URL}/`+userImage;
  }
  })
</script>

<style scoped>

</style>