FROM debian:bookworm

RUN apt update && apt install -y wget php php-mysqli php-fpm php-cli && \
    mkdir -p /var/www/html && \
    wget "https://www.adminer.org/latest.php" -O /var/www/html/index.php

EXPOSE 8080

CMD ["php", "-S", "0.0.0.0:8080", "-t", "/var/www/html"]
