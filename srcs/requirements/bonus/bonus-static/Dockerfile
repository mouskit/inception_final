FROM debian:bookworm

RUN apt update && apt install -y nginx && rm -rf /var/lib/apt/lists/*

# Copie du site statique
COPY index.html /var/www/html/index.html
COPY style.css /var/www/html/style.css

# Nginx écoute sur 80 dans le conteneur
EXPOSE 8081

# On remplace le port 80 par 8081 pour éviter les conflits
#RUN sed -i 's/listen 80;/listen 8081;/' /etc/nginx/sites-enabled/default
RUN sed -i 's/listen 80 default_server;/listen 8081 default_server;/' /etc/nginx/sites-available/default && \
    sed -i 's/listen \[::\]:80 default_server;/listen \[::\]:8081 default_server;/' /etc/nginx/sites-available/default


CMD ["nginx", "-g", "daemon off;"]
