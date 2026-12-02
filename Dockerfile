# 1. Image de base : PHP 8.3 (version légère "alpine")
FROM php:8.3-cli-alpine

# 2. Dossier de travail dans le conteneur
WORKDIR /app

# 3. Copier tous les fichiers du projet dans le conteneur
COPY . /app

# 4. Port utilisé par le projet
EXPOSE 8000

# 5. Commande lancée au démarrage du conteneur (serveur PHP intégré)
CMD ["php", "-S", "0.0.0.0:8000", "-t", "/app"]
