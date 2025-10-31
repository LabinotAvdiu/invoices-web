import { createApp } from 'vue'
import { createRouter, createWebHistory } from 'vue-router'
import PrimeVue from 'primevue/config'
import InputText from 'primevue/inputtext'
import InputMask from 'primevue/inputmask'
import Dropdown from 'primevue/dropdown'
import Password from 'primevue/password'
import Button from 'primevue/button'
import Message from 'primevue/message'
import './style.css'
import App from './App.vue'
import Inscription from './views/Inscription.vue'
import Home from './views/Home.vue'
import Login from './views/Login.vue'

const routes = [
  { path: '/', name: 'Accueil', component: Home },
  { path: '/connexion', name: 'Connexion', component: Login },
  { path: '/inscription', name: 'Inscription', component: Inscription }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

const app = createApp(App)

app.use(router)
app.use(PrimeVue)

app.component('InputText', InputText)
app.component('InputMask', InputMask)
app.component('Dropdown', Dropdown)
app.component('Password', Password)
app.component('Button', Button)
app.component('Message', Message)

app.mount('#app')

