export const BASE_URL = 'http://127.0.0.1:8000'

export const headersConfig = (token,contentType) => {
    if(!contentType){
        contentType = 'application/json'
    }

    const config = {
        headers:{
            "Authorization":`Bearer ${token}`,
            "Content-Type":`${contentType}`
        }
    }

    return config
}