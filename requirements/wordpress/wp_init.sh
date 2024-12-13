#!/bin/bash

while ! mysqladmin ping -h mariadb --silent; do
  echo "Waiting for MariaDB to be ready..."
  echo "Trying to connect to MariaDB at mariadb with user ${WORDPRESS_DB_USER}"
  sleep 2
done

echo "MariaDB is ready. Proceeding with WordPress setup."

cd /var/www/html

# Download wp-cli if not already present
chmod +x wp-cli.phar
echo "Proceeding with WordPress."
if [ ! -f wp-cli.phar ]; then
  curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
  chmod +x wp-cli.phar
fi

# Download WordPress core files if not already present
if [ ! -f wp-config.php ]; then
  ./wp-cli.phar core download --allow-root
  ./wp-cli.phar config create --dbname=${WORDPRESS_DB_NAME} --dbuser=${WORDPRESS_DB_USER} --dbpass=${WORDPRESS_DB_PASSWORD} --dbhost=${WORDPRESS_DB_HOST} --allow-root
fi

# Reset WordPress installation if already installed
if ./wp-cli.phar core is-installed --allow-root; then
  ./wp-cli.phar db reset --yes --allow-root
fi

# Install WordPress
./wp-cli.phar core install --url=${WORDPRESS_URL} --title="${WORDPRESS_TITLE}" --admin_user=${WORDPRESS_ADMIN_USER} --admin_password=${WORDPRESS_ADMIN_PASSWORD} --admin_email=${WORDPRESS_ADMIN_EMAIL} --allow-root
./wp-cli.phar user create ${WORDPRESS_USER} ${WORDPRESS_USER_EMAIL} --user_pass=${WORDPRESS_USER_PASSWORD} --role=author --allow-root

echo "script ended with WordPress."

# Start PHP-FPM
php-fpm8.2 -F