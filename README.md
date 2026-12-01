# Application Dashboard — Back-end (API)

API REST développée avec NestJS et Prisma pour le projet **Application Dashboard** (CRM de suivi de recherche d'emploi). Le dépôt de l'interface front-end est disponible sur [application-dashboard-frontend](https://github.com/Xiious/application-dashboard-frontend).

## Fonctionnalités de l'API

- **Authentification :** inscription, connexion par identifiants avec rotation de tokens JWT (Access / Refresh) et authentification Google OAuth2.
- **Analyse d'offres par IA :** réception du texte brut d'une offre d'emploi et extraction structurée des données via l'API Groq (`llama-3.3-70b-versatile`).
- **Gestion des données :** opérations CRUD complètes sur les offres, les candidatures et les utilisateurs via Prisma ORM et MySQL.

## Stack technique

- **Framework :** NestJS, TypeScript
- **Base de données & ORM :** MySQL, Prisma
- **Sécurité & Auth :** Passport, JWT, Google OAuth2
- **IA :** API Groq (`llama-3.3-70b-versatile`)
- **Conteneurisation :** Docker, Docker Compose

## Installation en local

1. Cloner le dépôt :
   `git clone https://github.com/Xiious/application-dashboard-backend.git`
2. Accéder au dossier du projet :
   `cd application-dashboard-backend`
3. Installer les dépendances :
   `npm install`
4. Copier le fichier `.env.example` en `.env` et renseigner les variables d'environnement (secrets JWT, identifiants Google OAuth et clé API Groq).
5. Démarrer la base de données MySQL avec Docker :
   `docker compose up -d`
6. Appliquer les migrations Prisma :
   `npx prisma migrate dev`
7. Lancer le serveur en mode développement :
   `npm run start:dev`
