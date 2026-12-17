# Projet final ECE — Linux, Git et Docker

Final Project - Linux Server Administration, Git & Docker

## Installation sur Ubuntu

Installer les logiciels nécessaires :

```bash
sudo apt update
sudo apt install -y docker.io git curl
sudo systemctl enable --now docker
sudo usermod -aG docker $USER
newgrp docker
```

Cloner le projet :

```bash
mkdir -p ~/serveur
cd ~/serveur
git clone https://github.com/Site-Equipe/projet-final.git
cd projet-final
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

Le script réalise automatiquement les opérations suivantes :

- Récupération des dernières modifications Git.
- Construction de l'image Docker.
- Suppression de l'ancien conteneur si nécessaire.
- Lancement du nouveau conteneur.
- Vérification de la réponse HTTP du site.

En cas de réussite, le script affiche « Déploiement réussi ».
En cas d'échec, il affiche un message d'erreur.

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

Tester le domaine depuis Ubuntu :

```bash
curl http://site-equipe.test:8081
```

Le site est accessible localement sur :

http://site-equipe.test:8081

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