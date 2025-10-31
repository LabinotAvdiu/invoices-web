<template>
  <div class="inscription-page">
    <div class="container">
      <div class="registration-card">
        <div class="header">
          <h1 class="title">Créez votre compte</h1>
          <p class="subtitle">Rejoignez-nous pour gérer simplement vos devis et factures.</p>
        </div>

        <form @submit.prevent="handleSubmit" class="form">
          <!-- Prénom et Nom -->
          <div class="form-row">
            <div class="form-group">
              <label for="prenom" class="label">Prénom</label>
              <span class="p-input-icon-left">
                <i class="pi pi-user" />
                <InputText
                  id="prenom"
                  v-model="form.prenom"
                  placeholder="Entrez votre prénom"
                  :class="{ 'p-invalid': errors.prenom }"
                  class="full-width"
                />
              </span>
              <small v-if="errors.prenom" class="p-error">{{ errors.prenom }}</small>
            </div>
            <div class="form-group">
              <label for="nom" class="label">Nom</label>
              <span class="p-input-icon-left">
                <i class="pi pi-user" />
                <InputText
                  id="nom"
                  v-model="form.nom"
                  placeholder="Entrez votre nom"
                  :class="{ 'p-invalid': errors.nom }"
                  class="full-width"
                />
              </span>
              <small v-if="errors.nom" class="p-error">{{ errors.nom }}</small>
            </div>
          </div>

          <!-- Email -->
          <div class="form-group">
            <label for="email" class="label">Email</label>
            <span class="p-input-icon-left">
              <i class="pi pi-envelope" />
              <InputText
                id="email"
                v-model="form.email"
                type="email"
                placeholder="Entrez votre adresse email"
                :class="{ 'p-invalid': errors.email }"
                class="full-width"
              />
            </span>
            <small v-if="errors.email" class="p-error">{{ errors.email }}</small>
          </div>

          <!-- Mot de passe et Confirmation -->
          <div class="form-row">
            <div class="form-group">
              <label for="password" class="label">Mot de passe</label>
              <div class="password-wrapper">
                <i class="pi pi-lock password-icon" />
                <Password
                  id="password"
                  v-model="form.password"
                  placeholder="Créez un mot de passe"
                  :class="{ 'p-invalid': errors.password }"
                  :feedback="false"
                  toggleMask
                  class="full-width password-field"
                  inputClass="full-width password-input"
                />
              </div>
              <small v-if="errors.password" class="p-error">{{ errors.password }}</small>
            </div>
            <div class="form-group">
              <label for="confirmPassword" class="label">Confirmation</label>
              <div class="password-wrapper">
                <i class="pi pi-lock password-icon" />
                <Password
                  id="confirmPassword"
                  v-model="form.confirmPassword"
                  placeholder="Confirmez le mot de passe"
                  :class="{ 'p-invalid': errors.confirmPassword }"
                  :feedback="false"
                  toggleMask
                  class="full-width password-field"
                  inputClass="full-width password-input"
                />
              </div>
              <small v-if="errors.confirmPassword" class="p-error">{{ errors.confirmPassword }}</small>
            </div>
          </div>

          <!-- Téléphone -->
          <div class="form-group">
            <label for="telephone" class="label">Téléphone</label>
            <span class="p-input-icon-left">
              <i class="pi pi-phone" />
              <InputMask
                id="telephone"
                v-model="form.telephone"
                mask="99 99 99 99 99"
                placeholder="Entrez votre numéro de téléphone"
                :class="{ 'p-invalid': errors.telephone }"
                class="full-width"
              />
            </span>
            <small v-if="errors.telephone" class="p-error">{{ errors.telephone }}</small>
          </div>

          <!-- Adresse -->
          <div class="form-group">
            <label for="adresse" class="label">Adresse</label>
            <span class="p-input-icon-left">
              <i class="pi pi-home" />
              <InputText
                id="adresse"
                v-model="form.adresse"
                placeholder="Entrez votre adresse"
                :class="{ 'p-invalid': errors.adresse }"
                class="full-width"
              />
            </span>
            <small v-if="errors.adresse" class="p-error">{{ errors.adresse }}</small>
          </div>

          <!-- Ville et Code postal -->
          <div class="form-row">
            <div class="form-group">
              <label for="ville" class="label">Ville</label>
              <span class="p-input-icon-left">
                <i class="pi pi-building" />
                <InputText
                  id="ville"
                  v-model="form.ville"
                  placeholder="Entrez votre ville"
                  :class="{ 'p-invalid': errors.ville }"
                  class="full-width"
                />
              </span>
              <small v-if="errors.ville" class="p-error">{{ errors.ville }}</small>
            </div>
            <div class="form-group">
              <label for="codePostal" class="label">Code postal</label>
              <span class="p-input-icon-left">
                <i class="pi pi-folder" />
                <InputMask
                  id="codePostal"
                  v-model="form.codePostal"
                  mask="99999"
                  placeholder="Entrez votre code postal"
                  :class="{ 'p-invalid': errors.codePostal }"
                  class="full-width"
                />
              </span>
              <small v-if="errors.codePostal" class="p-error">{{ errors.codePostal }}</small>
            </div>
          </div>

          <!-- Pays -->
          <div class="form-group">
            <label for="pays" class="label">Pays</label>
            <span class="p-input-icon-left">
              <i class="pi pi-globe" />
              <Dropdown
                id="pays"
                v-model="form.pays"
                :options="countries"
                optionLabel="name"
                optionValue="code"
                placeholder="Sélectionnez votre pays"
                :class="{ 'p-invalid': errors.pays }"
                class="full-width"
              />
            </span>
            <small v-if="errors.pays" class="p-error">{{ errors.pays }}</small>
          </div>

          <!-- Bouton d'inscription -->
          <Button
            type="submit"
            label="S'inscrire"
            class="p-button-primary submit-button"
          />

          <!-- Lien de connexion -->
          <div class="login-link">
            <span>Déjà un compte ?</span>
            <router-link to="/connexion" class="link">Se connecter</router-link>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script>
import { ref, reactive } from 'vue'

export default {
  name: 'Inscription',
  setup() {
    const form = reactive({
      prenom: '',
      nom: '',
      email: '',
      password: '',
      confirmPassword: '',
      telephone: '',
      adresse: '',
      ville: '',
      codePostal: '',
      pays: 'FR'
    })

    const errors = reactive({})

    const countries = [
      { name: 'France', code: 'FR' },
      { name: 'Belgique', code: 'BE' },
      { name: 'Suisse', code: 'CH' },
      { name: 'Canada', code: 'CA' },
      { name: 'Espagne', code: 'ES' },
      { name: 'Allemagne', code: 'DE' },
      { name: 'Italie', code: 'IT' },
      { name: 'Royaume-Uni', code: 'GB' }
    ]

    const validateEmail = (email) => {
      const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
      return re.test(email)
    }

    const validate = () => {
      // Reset errors
      Object.keys(errors).forEach(key => delete errors[key])

      // Validation
      if (!form.prenom.trim()) {
        errors.prenom = 'Le prénom est requis'
      }

      if (!form.nom.trim()) {
        errors.nom = 'Le nom est requis'
      }

      if (!form.email.trim()) {
        errors.email = 'L\'email est requis'
      } else if (!validateEmail(form.email)) {
        errors.email = 'Veuillez entrer une adresse email valide'
      }

      if (!form.password) {
        errors.password = 'Le mot de passe est requis'
      } else if (form.password.length < 6) {
        errors.password = 'Le mot de passe doit contenir au moins 6 caractères'
      }

      if (!form.confirmPassword) {
        errors.confirmPassword = 'La confirmation du mot de passe est requise'
      } else if (form.password !== form.confirmPassword) {
        errors.confirmPassword = 'Les mots de passe ne correspondent pas'
      }

      if (!form.telephone.trim()) {
        errors.telephone = 'Le téléphone est requis'
      }

      if (!form.adresse.trim()) {
        errors.adresse = 'L\'adresse est requise'
      }

      if (!form.ville.trim()) {
        errors.ville = 'La ville est requise'
      }

      if (!form.codePostal.trim()) {
        errors.codePostal = 'Le code postal est requis'
      }

      if (!form.pays) {
        errors.pays = 'Le pays est requis'
      }

      return Object.keys(errors).length === 0
    }

    const handleSubmit = () => {
      if (validate()) {
        console.log('Formulaire valide:', form)
        // Ici vous pouvez ajouter la logique pour envoyer les données au serveur
        alert('Inscription réussie !')
      }
    }

    return {
      form,
      errors,
      countries,
      handleSubmit
    }
  }
}
</script>

<style scoped>
.inscription-page {
  min-height: 100vh;
  background: #f5f5f5;
  padding: 3rem 1rem;
  display: flex;
  align-items: center;
  justify-content: center;
}

.container {
  width: 100%;
  max-width: 700px;
}

.registration-card {
  background: white;
  border-radius: 12px;
  padding: 3rem;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
}

.header {
  text-align: center;
  margin-bottom: 2.5rem;
}

.title {
  font-size: 1.875rem;
  font-weight: bold;
  color: #1f2937;
  margin: 0 0 0.5rem 0;
}

.subtitle {
  font-size: 0.95rem;
  color: #6b7280;
  margin: 0;
}

.form {
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.form-row {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 1.25rem;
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

.full-width {
  width: 100%;
}

.submit-button {
  width: 100%;
  margin-top: 0.5rem;
  padding: 0.875rem;
  font-size: 1rem;
  font-weight: 500;
  border-radius: 8px;
}

.login-link {
  text-align: center;
  margin-top: 1.5rem;
  color: #6b7280;
  font-size: 0.9rem;
}

.login-link .link {
  color: #667eea;
  text-decoration: none;
  font-weight: 500;
  margin-left: 0.5rem;
}

.login-link .link:hover {
  text-decoration: underline;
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
:deep(.p-password input),
:deep(.p-dropdown),
:deep(.p-inputmask) {
  width: 100%;
  padding-left: 2.5rem;
  border-radius: 8px;
  border: 1px solid #d1d5db;
  padding-top: 0.75rem;
  padding-bottom: 0.75rem;
  font-size: 0.95rem;
}

:deep(.p-inputtext:focus),
:deep(.p-password input:focus),
:deep(.p-dropdown:focus),
:deep(.p-inputmask:focus) {
  border-color: #667eea;
  box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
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

:deep(.p-dropdown) {
  width: 100%;
}

:deep(.p-dropdown .p-dropdown-label) {
  padding-left: 2.5rem;
  padding-right: 2.5rem;
  border-radius: 8px;
  border: 1px solid #d1d5db;
  padding-top: 0.75rem;
  padding-bottom: 0.75rem;
  font-size: 0.95rem;
}

:deep(.p-dropdown:not(.p-disabled):hover) {
  border-color: #667eea;
}

:deep(.p-dropdown:not(.p-disabled).p-focus) {
  border-color: #667eea;
  box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
}

:deep(.p-dropdown .p-dropdown-trigger) {
  width: 2.5rem;
  color: #6b7280;
}

:deep(.p-dropdown .p-dropdown-label.p-placeholder) {
  color: #9ca3af;
}

:deep(.p-button) {
  background: #667eea;
  border: none;
  border-radius: 8px;
}

:deep(.p-button:hover) {
  background: #5568d3;
}

@media (max-width: 640px) {
  .form-row {
    grid-template-columns: 1fr;
  }

  .registration-card {
    padding: 2rem 1.5rem;
  }

  .inscription-page {
    padding: 2rem 1rem;
  }
}
</style>

