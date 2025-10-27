#!/bin/bash
set -x

mkdir -p /run/mysqld
chown -R mysql:mysql /run/mysqld
chown -R mysql:mysql /var/lib/mysql

# Initialize database if it doesn't exist
if [ ! -d "/var/lib/mysql/mysql" ]; then
    echo "Initializing MariaDB data directory..."
    mysql_install_db --user=mysql --datadir=/var/lib/mysql
fi

# Start MariaDB in the background
/usr/bin/mysqld_safe --datadir='/var/lib/mysql' &
PID=$!

# Wait for MariaDB to start
while ! mysqladmin ping -hlocalhost --silent; do
    echo "Waiting for MariaDB..."
    sleep 1
done

# Check if the root password is set. If not, set it using --skip-grant-tables.
# This block ensures root password is set even if initial setup was skipped.
if ! mysql -u root -p"${MYSQL_ROOT_PASSWORD}" -e "SELECT 1;" >/dev/null 2>&1; then
    echo "Root password not set or incorrect. Attempting to set it using --skip-grant-tables..."
    # Shut down current mysqld_safe if it's running
    mysqladmin -u root -p"${MYSQL_ROOT_PASSWORD}" shutdown >/dev/null 2>&1 || true
    wait $PID >/dev/null 2>&1 || true

    # Restart with --skip-grant-tables
    /usr/bin/mysqld_safe --datadir='/var/lib/mysql' --skip-grant-tables &
    PID=$!
    while ! mysqladmin ping -hlocalhost --silent; do
        echo "Waiting for MariaDB (skip-grant-tables) to set root password..."
        sleep 1
    done

    mysql -u root <<-EOF
    ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';
    FLUSH PRIVILEGES;
EOF
    echo "Root password set. Shutting down temporary MariaDB."
    mysqladmin -u root -p"${MYSQL_ROOT_PASSWORD}" shutdown
    wait $PID
    
    # Restart MariaDB normally
    /usr/bin/mysqld_safe --datadir='/var/lib/mysql' &
    PID=$!
    while ! mysqladmin ping -hlocalhost --silent; do
        echo "Waiting for MariaDB (normal mode) after root password set..."
        sleep 1
    done
fi

# Now that root password is confirmed, create database and user if they don't exist
echo "Checking and creating database and user..."
if ! mysql -u root -p"${MYSQL_ROOT_PASSWORD}" -e "USE \`${MYSQL_DATABASE}\`;" >/dev/null 2>&1; then
    echo "Database '${MYSQL_DATABASE}' not found. Creating..."
    mysql -u root -p"${MYSQL_ROOT_PASSWORD}" <<-EOF
    CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;
    FLUSH PRIVILEGES;
EOF
fi

if ! mysql -u root -p"${MYSQL_ROOT_PASSWORD}" -e "SELECT User FROM mysql.user WHERE User='${MYSQL_USER}';" | grep -q "${MYSQL_USER}"; then
    echo "User '${MYSQL_USER}' not found. Creating..."
    mysql -u root -p"${MYSQL_ROOT_PASSWORD}" <<-EOF
    CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
    GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO '${MYSQL_USER}'@'%';
    FLUSH PRIVILEGES;
EOF
fi

# Ensure the background MariaDB is stopped before starting foreground
mysqladmin -u root -p"${MYSQL_ROOT_PASSWORD}" shutdown >/dev/null 2>&1 || true
wait $PID >/dev/null 2>&1 || true

echo "Starting MariaDB in foreground..."
exec /usr/bin/mysqld_safe --datadir='/var/lib/mysql'