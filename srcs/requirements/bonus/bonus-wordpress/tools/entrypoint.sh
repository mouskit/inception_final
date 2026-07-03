#!/bin/bash

# Attendre que MariaDB soit prêt

echo "Waiting for MariaDB..."
for i in {1..60}; do
    if mariadb -h"bonus-$DB_HOST" -P"$DB_PORT" -u"$DB_USER" -p"$DB_PASSWORD" "$DB_NAME" &> /dev/null; then
        echo "MariaDB is ready!"
        break
    fi
    sleep 1
done

if [ $i -eq 60 ]; then
    echo "Error: MariaDB did not respond after 60 seconds."
    exit 1
fi

# Installer WordPress si pas déjà installé
if [ ! -f /var/www/html/wp-config.php ]; then
    echo "Downloading WordPress..."
    wp core download --allow-root

    echo "Creating wp-config.php..."
    wp config create \
        --dbname="$DB_NAME" \
        --dbuser="$DB_USER" \
        --dbpass="$DB_PASSWORD" \
        --dbhost="bonus-$DB_HOST:$DB_PORT" \
        --allow-root

    echo "Installing WordPress..."
    wp core install \
        --url="$WP_URL" \
        --title="$WP_TITLE" \
        --admin_user="$WP_ADMIN" \
        --admin_password="$WP_ADMIN_PASSWORD" \
        --admin_email="$WP_ADMIN_EMAIL" \
        --skip-email \
        --allow-root

    wp user create $WP_USER $WP_USER_EMAIL --user_pass=$WP_USER_PASSWORD --role=subscriber --allow-root

    wp plugin install redis-cache --activate --allow-root
    
    wp config set WP_REDIS_HOST "bonus-redis" --allow-root
    wp config set WP_REDIS_PORT "6379" --allow-root
    wp config set WP_CACHE true --raw --allow-root

    wp redis enable --allow-root



fi

exec "$@"