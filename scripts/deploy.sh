#!/usr/bin/env bash

# Arrête le script si une commande échoue
set -e

# Affiche un message en cas d'erreur
trap 'echo "Échec du déploiement"; exit 1' ERR

# Se place dans le dossier du projet
cd "$(dirname "$0")/.."

# Vérifie que le dépôt est sur main
if [ "$(git branch --show-current)" != "main" ]; then
    echo "Le déploiement doit être lancé depuis main"
    exit 1
fi
# Vérifie que Docker est disponible
if ! docker info >/dev/null 2>&1; then
    echo "Échec du déploiement : Docker est indisponible"
    exit 1
fi
# Récupère les dernières modifications
git pull --ff-only origin main
# Construit l'image Docker
docker build -t projet-final .

# Supprime l'ancien conteneur du site s'il existe
if docker container inspect site >/dev/null 2>&1; then
    docker rm -f site
fi

# Lance le nouveau conteneur
docker run -d --name site -p 8081:80 projet-final

# Attend 2 secondes pour laisser le temps à Apache de démarrer
sleep 2

# Vérifie que le site répond
if curl --fail --silent --retry 5 --retry-connrefused \
    --connect-timeout 2 --max-time 5 \
    --retry-delay 1 http://localhost:8081 >/dev/null; then

    # Confirme la réussite
    echo "Déploiement réussi"

else
    # Signale un échec
    echo "Échec du déploiement"
    # Affiche les derniers journaux pour identifier le problème
    docker logs --tail 20 site >&2 || true

    # Termine avec un code d'erreur
    exit 1
fi