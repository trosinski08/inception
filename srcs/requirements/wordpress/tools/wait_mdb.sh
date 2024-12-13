#!/bin/bash

# Wait for MariaDB to be ready
while ! mysqladmin ping -h mariadb --silent; do
  echo "Waiting for MariaDB to be ready..."
  echo "Trying to connect to MariaDB at mariadb with user ${WORDPRESS_DB_USER}"
  sleep 2
done

echo "MariaDB is ready. Proceeding with WordPress setup."

exec "$@"