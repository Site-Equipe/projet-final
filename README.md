# Projet final — Linux, GitHub et Docker

## Présentation
Ce dépôt contient le projet final d'administration Linux : un site PHP servi par Apache dans un conteneur Docker, avec des scripts Bash de déploiement et de statistiques.

## Prérequis
- Ubuntu (ou Ubuntu sous WSL).
- Git.
- Docker Engine.
- curl.

## Installation sur un serveur neuf
Mettez à jour le système et installez Git, Docker Engine et curl selon les procédures vues en TP. Clonez ensuite le dépôt :

```bash
git clone https://github.com/Site-Equipe/projet-final.git
cd projet-final
```

Ajoutez le domaine local de l'équipe dans `/etc/hosts` (remplacez `votre-equipe` par le nom convenu) :

```bash
echo "127.0.0.1 votre-equipe.test" | sudo tee -a /etc/hosts
```

Rendez les scripts exécutables et lancez le premier déploiement :

```bash
chmod +x scripts/deploy.sh scripts/stats.sh
./scripts/deploy.sh
```

Vérifiez le site :

```bash
curl http://votre-equipe.test:8081
```

## Scripts
- `scripts/deploy.sh` : récupère `main`, construit l'image Docker, remplace le conteneur `site` et vérifie la réponse HTTP.
- `scripts/stats.sh [nom_conteneur]` : analyse les logs Apache et affiche le nombre de requêtes, les erreurs 404, l'IP la plus active et la page la plus demandée. Le conteneur par défaut est `site`.

## Captures à ajouter
Les captures doivent être réalisées sur la machine de l'équipe après les tests réels. Placez-les dans `docs/screenshots/` :
1. `deploy.png` : exécution réussie de `./scripts/deploy.sh`.
2. `stats.png` : résultat de `./scripts/stats.sh`.
3. `curl.png` : résultat de `curl http://votre-equipe.test:8081`.

## Répartition du travail
- Axel (`Azzgar-gif`) : script de statistiques (à confirmer par l'historique final).
- Arthur (`arthur-hrg`) : script de déploiement (à confirmer par l'historique final).
- NydaDS (`danyds7820-cmd`) : Dockerfile (à confirmer par l'historique final).
- La création du site et la consolidation du README sont à confirmer par les commits finaux.

## Développement
Les changements passent par une branche dédiée et une Pull Request vers `main`. Les Pull Requests sont fusionnées en Squash après revue et approbation.
