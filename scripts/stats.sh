#!/usr/bin/env bash
# Arrête le script si une commande importante échoue.
set -e

# Choisit le nom du conteneur donné en argument, ou "site" par défaut.
container="${1:-site}"

# Vérifie que le conteneur existe avant de lire ses journaux.
if ! docker container inspect "$container" >/dev/null 2>&1; then
  echo "Erreur : le conteneur '$container' n'existe pas."
  exit 1
fi

# Récupère les journaux du conteneur en masquant les messages d'erreur.
logs="$(docker logs "$container" 2>/dev/null || true)"

# Vérifie que le conteneur possède des journaux.
if [[ -z "$logs" ]]; then
  echo "Aucune visite enregistrée pour le conteneur '$container'."
  exit 1
fi

# Compte les requêtes GET enregistrées dans les journaux.
requests="$(printf '%s\n' "$logs" | grep -c '"GET ' || true)"

# Compte les réponses HTTP 404.
errors_404="$(printf '%s\n' "$logs" | grep -c ' 404 ' || true)"

# Cherche l'adresse IP qui apparaît le plus souvent.
top_ip="$(printf '%s\n' "$logs" | grep '"GET ' | cut -d' ' -f1 | sort | uniq -c | sort -rn | head -n1 | sed 's/^ *[0-9]* //' || true)"

# Cherche la page qui apparaît le plus souvent dans les requêtes GET.
top_page="$(printf '%s\n' "$logs" | grep '"GET ' | cut -d' ' -f7 | sort | uniq -c | sort -rn | head -n1 | sed 's/^ *[0-9]* //' || true)"

# Vérifie qu'au moins une visite a été enregistrée.
if [[ "$requests" -eq 0 ]]; then
  echo "Aucune visite HTTP enregistrée pour le conteneur '$container'."
  exit 1
fi

# Affiche le nombre de requêtes.
echo "Requêtes : $requests"

# Affiche le nombre d'erreurs 404.
echo "Erreurs 404 : $errors_404"

# Affiche l'adresse IP la plus active.
echo "IP la plus active : $top_ip"

# Affiche la page la plus demandée.
echo "Page la plus demandée : $top_page"
