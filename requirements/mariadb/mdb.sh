#!/bin/bash

# Start the MariaDB server
mysqld_safe --skip-networking &

# Wait for the MariaDB server to start
sleep 5

# Check if the database already exists
if ! mysql -u root -p${ROOT_PASSWORD} -e "USE ${DB_NAME}"; then
  # Load the initial SQL script if the database does not exist
  mysql -u root -p${ROOT_PASSWORD} < /etc/mysql/init.sql
fi

# Stop the MariaDB server
mysqladmin -u root -p${ROOT_PASSWORD} shutdown

# Start the MariaDB server normally
exec mysqld_safe