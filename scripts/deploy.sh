#!/usr/bin/env bash
# Arrête immédiatement en cas d'erreur, de variable non définie ou de pipeline en échec.
set -Eeuo pipefail

# Se place à la racine du dépôt, quel que soit le répertoire courant.
cd "$(git rev-parse --show-toplevel)"

# Vérifie la présence des outils requis avant de commencer.
for command in git docker curl; do
  if ! command -v "$command" >/dev/null 2>&1; then
    echo "Échec du déploiement : commande requise introuvable : $command" >&2
    exit 1
  fi
done

# Récupère les dernières modifications de la branche principale.
git pull --ff-only origin main

# Construit l'image Docker du projet.
docker build -t projet-final .

# Supprime l'ancien conteneur s'il existe.
docker rm -f site >/dev/null 2>&1 || true

# Démarre le nouveau conteneur en publiant le port 8081 vers le port 80.
docker run -d --name site --restart unless-stopped -p 8081:80 projet-final

# Vérifie que le site répond en HTTP, avec plusieurs tentatives au démarrage.
for attempt in {1..10}; do
  if curl --fail --silent --show-error http://localhost:8081 >/dev/null; then
    echo "Déploiement réussi"
    exit 0
  fi
  sleep 2
done

# Signale l'échec et affiche les derniers journaux pour faciliter le diagnostic.
echo "Échec du déploiement : le site ne répond pas sur le port 8081." >&2
docker logs --tail 50 site >&2 || true
exit 1
