FROM php:8.2-apache
WORKDIR /var/www/html
RUN apt-get update -y \
    && apt-get install -y libicu-dev libzip-dev libonig-dev unzip \
    && docker-php-ext-install intl mbstring mysqli pdo pdo_mysql zip \
    && a2enmod rewrite
RUN sed -i 's!/var/www/html!/var/www/html/public!g' /etc/apache2/sites-available/000-default.conf
