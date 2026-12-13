# Utilise l'image officielle PHP 8.4 avec Apache.
FROM php:8.4-apache

# Copie uniquement les fichiers du site dans la racine web Apache.
COPY site/ /var/www/html/

# Documente le port HTTP exposé par Apache.
EXPOSE 80
