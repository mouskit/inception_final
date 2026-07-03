FROM debian:bookworm

RUN apt-get update && apt-get install -y \
    mariadb-server \
 && rm -rf /var/lib/apt/lists/*

# Copie du script d'initialisation
#COPY ./tools/init.sql /init.sql
COPY ./tools/entrypoint.sh /entrypoint.sh
COPY ./conf/my.cnf /etc/mysql/mariadb.conf.d/
RUN chmod +x /entrypoint.sh

# Création du dossier PID (sinon MariaDB refuse de démarrer)
RUN mkdir -p /run/mysqld && chown -R mysql:mysql /run/mysqld

EXPOSE 3306

ENTRYPOINT ["/entrypoint.sh"]

CMD ["mysqld_safe"]
