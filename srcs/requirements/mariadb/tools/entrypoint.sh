#!/bin/bash
set -euo pipefail

if [ ! -d /var/lib/mysql/wordpress ]; then
    echo "Initializing MariaDB data directory..."
    mysql_install_db --user=mysql --ldata=/var/lib/mysql > /dev/null

    mysqld_safe --nowatch &
    echo "Waiting for MariaDB to start..."
    sleep 5

    echo "Creating database and user from environment variables..."

    mysql -u root <<-EOF
	CREATE DATABASE IF NOT EXISTS \`${DB_NAME}\`;
	CREATE USER IF NOT EXISTS '${DB_USER}'@'%' IDENTIFIED BY '${DB_PASSWORD}';
	GRANT ALL PRIVILEGES ON \`${DB_NAME}\`.* TO '${DB_USER}'@'%';
	FLUSH PRIVILEGES;
	EOF

    echo "Stopping temporary MariaDB..."
    mysqladmin shutdown
fi

echo "Starting MariaDB normally..."
exec "$@"

