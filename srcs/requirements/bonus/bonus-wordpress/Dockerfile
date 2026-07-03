FROM debian:bookworm

# Installation des dépendances PHP + utilitaires
RUN apt-get update && apt-get install -y \
    php-fpm \
    php-mysql \
    php-cli \
    php-curl \
    php-gd \
    php-mbstring \
    php-xml \
    php-zip \
    mariadb-client \
    curl \
    wget \
    unzip \
    php-redis \
 && rm -rf /var/lib/apt/lists/*

# Installation de WP-CLI
RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
 && chmod +x wp-cli.phar \
 && mv wp-cli.phar /usr/local/bin/wp

# Création du dossier WordPress
RUN mkdir -p /var/www/html
WORKDIR /var/www/html

# Copie du script d'entrypoint
COPY ./tools/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

COPY ./conf/www.conf /etc/php/8.2/fpm/pool.d/www.conf


EXPOSE 9000

ENTRYPOINT ["/entrypoint.sh"]
CMD ["php-fpm8.2", "-F"]
