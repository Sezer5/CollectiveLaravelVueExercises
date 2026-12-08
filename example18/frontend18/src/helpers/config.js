export const BASE_URL ='http://127.0.0.1:8000'

export const headersConfig = (token,contentType) => {
    let content = contentType;
    if(!contentType){
        content = "application/json"
    }

    const config = {
        headers:{
            "Authorization":`Bearer ${token}`,
            "Content-type": content
        }
    }

     return config
}

export const makeUniqueId = (length) => {
  let result = ''
  const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789'
  const charactersLength = characters.length
  let counter = 0
  while (counter < length) {
    result += characters.charAt(Math.floor(Math.random() * charactersLength))
    counter += 1
  }
  return result
}