<template>
  <div class="home">
    <header class="header">
      <h1>Invoices Web</h1>
      <p>Application Vue.js avec Docker</p>
    </header>
    <main class="main">
      <div class="card">
        <h2>Bienvenue !</h2>
        <p>Votre application Vue.js est prête à être utilisée.</p>
        <div style="display: flex; gap: 1rem; justify-content: center;">
          <router-link to="/connexion">
            <Button label="Se connecter" class="p-button-primary" />
          </router-link>
          <router-link to="/inscription">
            <Button label="S'inscrire" class="p-button-secondary" style="background: #6b7280; border: none;" />
          </router-link>
        </div>
      </div>
    </main>
  </div>
</template>

<script>
export default {
  name: 'Home'
}
</script>

<style scoped>
.home {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.header {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 2rem;
  text-align: center;
}

.header h1 {
  margin: 0 0 0.5rem 0;
  font-size: 2.5rem;
}

.header p {
  margin: 0;
  opacity: 0.9;
}

.main {
  flex: 1;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 2rem;
  background: #f5f5f5;
}

.card {
  background: white;
  border-radius: 12px;
  padding: 2rem;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  max-width: 500px;
  width: 100%;
  text-align: center;
}

.card h2 {
  margin: 0 0 1rem 0;
  color: #333;
}

.card p {
  color: #666;
  margin-bottom: 1.5rem;
}
</style>

