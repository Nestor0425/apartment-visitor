FROM php:7.4-apache

# Instalar cliente MySQL y certificados SSL
RUN apt-get update && apt-get install -y default-mysql-client ssl-cert && rm -rf /var/lib/apt/lists/*

# Instalar extensiones PHP
RUN docker-php-ext-install mysqli pdo pdo_mysql

# Habilitar módulos Apache necesarios
RUN a2enmod rewrite ssl

# Copiar código fuente
COPY . /var/www/html/

# Copiar certificados SSL
COPY ./certs/localhost+2.pem /etc/ssl/certs/localhost+2.pem
COPY ./certs/localhost+2-key.pem /etc/ssl/certs/localhost+2-key.pem

# Dar permisos a Apache
RUN chown -R www-data:www-data /var/www/html

# Copiar configuración de Apache para SSL
COPY ./apache-vhost.conf /etc/apache2/sites-available/default-ssl.conf

# Habilitar el sitio SSL
RUN a2ensite default-ssl.conf

# Exponer puertos necesarios
EXPOSE 80 443
