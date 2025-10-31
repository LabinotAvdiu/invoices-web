# Invoices Web - Application Vue.js avec Docker

Application Vue.js containerisée avec Docker et commandes Make.

## Prérequis

- Docker et Docker Compose installés
- Make installé sur votre système

## Installation et lancement

### Installation des dépendances
```bash
make install
```

### Lancer l'application
```bash
make up
```

L'application sera accessible à l'adresse: http://localhost:5173

## Autres commandes disponibles

- `make down` - Arrêter les conteneurs
- `make clean` - Arrêter et supprimer les volumes
- `make build` - Reconstruire l'image Docker
- `make logs` - Voir les logs du conteneur

## Structure du projet

```
.
├── src/
│   ├── App.vue
│   ├── main.js
│   └── style.css
├── Dockerfile
├── docker-compose.yml
├── Makefile
├── package.json
└── vite.config.js
```

