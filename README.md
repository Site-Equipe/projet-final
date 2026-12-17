# Projet final — Site Equipe

Final Project - Linux Server Administration, Git &amp; Docker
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