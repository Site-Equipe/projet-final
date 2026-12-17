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