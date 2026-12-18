# Projet final ECE — Linux, Git et Docker

Déploiement en équipe d'un site web dans Docker sur un serveur Linux (Ubuntu / WSL), piloté en ligne de commande et géré via GitHub (Issues, Pull Requests, revues et résolution de conflit).

## Installation sur un serveur neuf

1. Installer les paquets nécessaires :

```bash
sudo apt update
sudo apt install -y docker.io git curl
sudo systemctl enable --now docker
sudo usermod -aG docker $USER
# Si le groupe docker n'est pas encore actif, rouvrir le terminal ou lancer : newgrp docker
```

Cloner le projet :

```bash
mkdir -p ~/serveur
cd ~/serveur
git clone https://github.com/Site-Equipe/projet-final.git
cd projet-final
ls -l scripts/
```

## Vérifications Docker

Vérifier que le conteneur est démarré :

```bash
docker ps
```

Vérifier que le site répond :

```bash
curl -I http://localhost:8081
```

Consulter les 20 derniers journaux du conteneur :

```bash
docker logs --tail 20 site
```
## Configuration du domaine local

Sur Ubuntu, modifier le fichier hosts :

```bash
sudo nano /etc/hosts
```

Ajouter la ligne suivante :

```text
127.0.0.1 site-equipe.test
```

Enregistrer avec Ctrl+O, puis Entrée, et quitter avec Ctrl+X.


## Déploiement automatique

Depuis le terminal Ubuntu, se placer dans le dossier du projet :

```bash
cd ~/serveur/projet-final
git switch main
```

Lancer le script de déploiement :

```bash
./scripts/deploy.sh
```
Tester le domaine depuis Ubuntu :

```bash
curl http://site-equipe.test:8081
```

Le site est accessible localement sur :

http://site-equipe.test:8081


Le script réalise automatiquement les opérations suivantes :

- Récupération des dernières modifications Git.
- Construction de l'image Docker.
- Suppression de l'ancien conteneur `site` si nécessaire (en libérant le port `8081` du TP 3 si besoin).
- Lancement du nouveau conteneur `site` sur le port `8081:80`.
- Vérification de la réponse HTTP du site.


En cas de réussite, le script affiche « Déploiement réussi ».
En cas d'échec, il affiche un message d'erreur.


## Statistiques du site

Générer plusieurs requêtes HTTP depuis Ubuntu :

```bash
curl http://localhost:8081/
curl http://localhost:8081/
curl http://localhost:8081/page-inexistante
```

Exécuter le script de statistiques :

```bash
./scripts/stats.sh
```

Le script affiche :

- Le nombre de requêtes enregistrées.
- Le nombre d'erreurs HTTP 404.
- L'adresse IP la plus active.
- La page la plus demandée.

Il est également possible de préciser le nom du conteneur :

```bash
./scripts/stats.sh site
```

## Contributions des membres

| Membre | Contributions |
|---|---|
| Arthur Harang | Script de déploiement, README, reviews et résolution de conflit |
| Dany | Dockerfile, configuration Docker, documentation des tests et reviews |
| Azzgar | Site web, script de statistiques et préparation de la documentation |

## Technologies utilisées

- Ubuntu
- Git et GitHub
- Docker
- PHP
- Apache
- Bash
- HTML et CSS

## Captures d'écran

Tests réalisés sur le serveur Ubuntu de Dany.

### Déploiement réussi

![Déploiement réussi](docs/screenshots/deploy.jpeg)

### Statistiques du site

![Statistiques](docs/screenshots/stats.jpeg)

### Vérification du domaine local avec curl

![Vérification HTTP](docs/screenshots/curl.jpeg)