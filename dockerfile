FROM php:8.2-apache

# Instala as extensoes necessarias para conectar ao MySQL
RUN docker-php-ext-install pdo pdo_mysql

# Copia os arquivos da aplicacao
COPY site/ /var/www/html/

# Define a pasta de trabalho
WORKDIR /var/www/html/

# Porta do servidor Apache
EXPOSE 80
