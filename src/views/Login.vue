<template>
  <div class="login-page">
    <div class="container">
      <div class="login-card">
        <!-- Logo et nom -->
        <div class="logo-section">
          <div class="logo">
            <div class="logo-icon">
              <div class="logo-square">
                <i class="pi pi-check logo-check"></i>
                <i class="pi pi-file logo-file"></i>
              </div>
            </div>
            <span class="logo-text">ProGestion</span>
          </div>
        </div>

        <!-- Section de bienvenue -->
        <div class="welcome-section">
          <h1 class="welcome-title">Bienvenue</h1>
          <p class="welcome-subtitle">Connectez-vous à votre compte pour continuer</p>
        </div>

        <!-- Formulaire -->
        <form @submit.prevent="handleSubmit" class="login-form">
          <!-- Email -->
          <div class="form-group">
            <label for="email" class="label">Email</label>
            <span class="p-input-icon-left">
              <i class="pi pi-envelope" />
              <InputText
                id="email"
                v-model="form.email"
                type="email"
                placeholder="entrez votre email"
                :class="{ 'p-invalid': errors.email }"
                class="full-width"
              />
            </span>
            <small v-if="errors.email" class="p-error">{{ errors.email }}</small>
          </div>

          <!-- Mot de passe -->
          <div class="form-group">
            <label for="password" class="label">Mot de passe</label>
            <div class="password-wrapper">
              <i class="pi pi-lock password-icon" />
              <Password
                id="password"
                v-model="form.password"
                placeholder="entrez votre mot de passe"
                :class="{ 'p-invalid': errors.password || loginError }"
                :feedback="false"
                toggleMask
                class="full-width password-field"
                inputClass="full-width password-input"
              />
            </div>
            <small v-if="errors.password" class="p-error">{{ errors.password }}</small>
            <small v-if="loginError && !errors.password" class="p-error">{{ loginError }}</small>
          </div>

          <!-- Bouton de connexion -->
          <Button
            type="submit"
            label="Se connecter"
            class="p-button-primary login-button"
          />

          <!-- Lien d'inscription -->
          <div class="register-link">
            <span>Pas encore de compte ?</span>
            <router-link to="/inscription" class="link">S'inscrire</router-link>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script>
import { reactive, ref } from 'vue'
import { useRouter } from 'vue-router'

export default {
  name: 'Login',
  setup() {
    const router = useRouter()
    const loginError = ref('')

    const form = reactive({
      email: '',
      password: ''
    })

    const errors = reactive({})

    const validateEmail = (email) => {
      const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
      return re.test(email)
    }

    const validate = () => {
      // Reset errors
      Object.keys(errors).forEach(key => delete errors[key])
      loginError.value = ''

      // Validation
      if (!form.email.trim()) {
        errors.email = "L'email est requis"
      } else if (!validateEmail(form.email)) {
        errors.email = 'Veuillez entrer une adresse email valide'
      }

      if (!form.password) {
        errors.password = 'Le mot de passe est requis'
      }

      return Object.keys(errors).length === 0
    }

    const handleSubmit = () => {
      if (validate()) {
        // Ici vous pouvez ajouter la logique pour appeler votre API
        console.log('Connexion:', form)
        
        // Simulation d'une erreur de connexion (à remplacer par votre logique réelle)
        // Pour l'instant, on simule une erreur pour montrer le message
        loginError.value = 'Mot de passe ou email incorrect.'
        
        // Exemple de logique de connexion réussie (à décommenter quand l'API sera prête) :
        // if (loginSuccess) {
        //   router.push('/dashboard')
        // } else {
        //   loginError.value = 'Mot de passe ou email incorrect.'
        // }
      }
    }

    return {
      form,
      errors,
      loginError,
      handleSubmit
    }
  }
}
</script>

<style scoped>
.login-page {
  min-height: 100vh;
  background: #f5f5f5;
  padding: 2rem 1rem;
  display: flex;
  align-items: center;
  justify-content: center;
}

.container {
  width: 100%;
  max-width: 450px;
}

.login-card {
  background: white;
  border-radius: 12px;
  padding: 3rem;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
}

.logo-section {
  display: flex;
  justify-content: center;
  margin-bottom: 2.5rem;
}

.logo {
  display: flex;
  align-items: center;
  gap: 0.75rem;
}

.logo-icon {
  position: relative;
  width: 48px;
  height: 48px;
}

.logo-square {
  width: 48px;
  height: 48px;
  background: #e0f2fe;
  border-radius: 8px;
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
}

.logo-check {
  position: absolute;
  color: #60a5fa;
  font-size: 1.25rem;
  z-index: 2;
  font-weight: bold;
}

.logo-file {
  position: absolute;
  color: #93c5fd;
  font-size: 1.75rem;
  z-index: 1;
  opacity: 0.6;
  transform: translate(2px, 2px);
}

.logo-text {
  font-size: 1.5rem;
  font-weight: 600;
  color: #1f2937;
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
}

.welcome-section {
  text-align: center;
  margin-bottom: 2.5rem;
}

.welcome-title {
  font-size: 2rem;
  font-weight: bold;
  color: #1f2937;
  margin: 0 0 0.5rem 0;
}

.welcome-subtitle {
  font-size: 0.95rem;
  color: #6b7280;
  margin: 0;
}

.login-form {
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
}

.label {
  font-size: 0.875rem;
  font-weight: 500;
  color: #374151;
  margin-bottom: 0.25rem;
}

.p-input-icon-left {
  width: 100%;
  position: relative;
}

.p-input-icon-left i {
  color: #9ca3af;
  left: 0.75rem;
  position: absolute;
  top: 50%;
  transform: translateY(-50%);
  z-index: 1;
}

.password-wrapper {
  position: relative;
  width: 100%;
}

.password-icon {
  position: absolute;
  left: 0.75rem;
  top: 50%;
  transform: translateY(-50%);
  color: #9ca3af;
  z-index: 1;
}

.full-width {
  width: 100%;
}

.login-button {
  width: 100%;
  padding: 0.875rem;
  font-size: 1rem;
  font-weight: 500;
  border-radius: 8px;
  margin-top: 0.5rem;
}

.register-link {
  text-align: center;
  margin-top: 1.5rem;
  color: #6b7280;
  font-size: 0.9rem;
}

.register-link .link {
  color: #60a5fa;
  text-decoration: underline;
  margin-left: 0.25rem;
  cursor: pointer;
}

.register-link .link:hover {
  color: #3b82f6;
}

.p-error {
  display: block;
  margin-top: 0.25rem;
  color: #ef4444;
  font-size: 0.875rem;
}

:deep(.p-invalid) {
  border-color: #ef4444 !important;
}

:deep(.p-inputtext),
:deep(.p-password input) {
  width: 100%;
  padding-left: 2.5rem;
  border-radius: 8px;
  border: 1px solid #d1d5db;
  padding-top: 0.75rem;
  padding-bottom: 0.75rem;
  font-size: 0.95rem;
}

:deep(.p-inputtext:focus),
:deep(.p-password input:focus) {
  border-color: #667eea;
  box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
}

:deep(.p-password) {
  width: 100%;
  position: relative;
}

:deep(.p-password .p-password-input) {
  padding-left: 2.5rem !important;
}

:deep(.p-password .p-password-toggle-icon) {
  color: #9ca3af;
}

:deep(.p-button) {
  background: #3b82f6;
  border: none;
  border-radius: 8px;
}

:deep(.p-button:hover) {
  background: #2563eb;
}

@media (max-width: 640px) {
  .login-card {
    padding: 2rem 1.5rem;
  }

  .login-page {
    padding: 1.5rem 1rem;
  }
}
</style>

