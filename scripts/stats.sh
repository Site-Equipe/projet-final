#!/usr/bin/env bash
# Arrête le script en cas d'erreur non gérée.
set -Eeuo pipefail

# Utilise le premier argument comme nom de conteneur, ou site par défaut.
container="${1:-site}"

# Vérifie que Docker est disponible.
if ! command -v docker >/dev/null 2>&1; then
  echo "Erreur : Docker est introuvable." >&2
  exit 1
fi

# Vérifie que le conteneur existe.
if ! docker container inspect "$container" >/dev/null 2>&1; then
  echo "Erreur : le conteneur '$container' n'existe pas." >&2
  exit 1
fi

# Récupère les journaux Apache du conteneur.
logs="$(docker logs "$container" 2>/dev/null || true)"

# Refuse de produire des statistiques si aucun journal de visite n'est disponible.
if [[ -z "$logs" ]]; then
  echo "Aucune visite enregistrée dans les journaux du conteneur '$container'."
  exit 1
fi

# Compte les lignes de requêtes HTTP Apache.
requests="$(printf '%s\n' "$logs" | grep -Ec '"(GET|POST|HEAD|PUT|DELETE|OPTIONS|PATCH) ' || true)"

# Compte les réponses HTTP 404.
errors_404="$(printf '%s\n' "$logs" | grep -Ec '" 404 ' || true)"

# Extrait l'adresse IP la plus fréquente.
top_ip="$(printf '%s\n' "$logs" | grep -E '"(GET|POST|HEAD|PUT|DELETE|OPTIONS|PATCH) ' | cut -d ' ' -f 1 | sort | uniq -c | sort -rn | head -n 1 || true)"

# Extrait la page la plus demandée.
top_page="$(printf '%s\n' "$logs" | grep -E '"(GET|POST|HEAD|PUT|DELETE|OPTIONS|PATCH) ' | cut -d '"' -f 2 | cut -d ' ' -f 2 | sort | uniq -c | sort -rn | head -n 1 || true)"

# Vérifie qu'au moins une requête a été enregistrée.
if [[ "$requests" -eq 0 ]]; then
  echo "Aucune visite HTTP exploitable pour le conteneur '$container'."
  exit 1
fi

# Affiche les indicateurs demandés.
printf 'Statistiques du conteneur : %s\n' "$container"
printf 'Nombre de requêtes : %s\n' "$requests"
printf 'Erreurs 404 : %s\n' "$errors_404"
printf 'IP la plus active : %s\n' "${top_ip:-Indisponible}"
printf 'Page la plus demandée : %s\n' "${top_page:-Indisponible}"
