# Projet ECE — Linux et Docker

Final Project - Linux Server Administration, Git & Docker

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