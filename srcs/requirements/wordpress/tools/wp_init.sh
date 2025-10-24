#!/bin/sh


while ! mysqladmin ping -h "${WORDPRESS_DB_HOST}" --silent; do
  echo "Waiting for MariaDB to be ready..."
  sleep 2
done

echo "MariaDB is ready. Proceeding with WordPress setup."

cd /var/www/html
rm -rf *
chown -R www-data:www-data /var/www/html
chmod -R 755 /var/www/html


# Download wp-cli if not already present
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

# Ustawienie zmiennej HTTP_HOST
export HTTP_HOST=${WP_URL}

# Reset WordPress installation if already installed
if ./wp-cli.phar core is-installed --allow-root; then
  ./wp-cli.phar db reset --yes --allow-root
fi

# Install WordPress
./wp-cli.phar core install --url=${WP_URL} --title="${WP_TITLE}" --admin_user=${WP_ADMIN_NAME} --admin_password=${WP_ADMIN_PASS} --admin_email=${WP_ADMIN_EMAIL} --allow-root
./wp-cli.phar user create ${WP_USER_NAME} ${WP_USER_EMAIL} --user_pass=${WP_USER_PASS} --role=author --allow-root

# Enable Redis object cache
./wp-cli.phar plugin install redis-cache --activate --allow-root
./wp-cli.phar config set WP_REDIS_HOST redis --type=constant --allow-root
./wp-cli.phar redis enable --allow-root

echo "Script ended with WordPress."

# Start PHP-FPM
php-fpm81 -F