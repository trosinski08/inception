#!/bin/bash
set -x
# Wait for MariaDB to be ready
while ! mysqladmin ping -h mariadb --silent; do
    echo "Waiting for MariaDB..."
    sleep 10
done

# Add a small delay to ensure MariaDB is fully initialized and users are created
sleep 15

cd /var/www/html

# Download wp-cli if not already present
if [ ! -f wp-cli.phar ]; then
    curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
    chmod +x wp-cli.phar
fi

# Download WordPress core files if not already present
if [ ! -f index.php ]; then
    php ./wp-cli.phar core download --allow-root
fi

# Configure wp-config.php
cp wp-config-sample.php wp-config.php
sed -i "s/database_name_here/${MYSQL_DATABASE}/" wp-config.php
sed -i "s/username_here/${MYSQL_USER}/" wp-config.php
sed -i "s/password_here/${MYSQL_PASSWORD}/" wp-config.php
sed -i "s/localhost/mariadb/" wp-config.php


# Install WordPress if not already installed
if ! php ./wp-cli.phar core is-installed --allow-root; then
# ...existing code...
# Download Adminer if not present in WordPress root
if [ ! -f /var/www/html/adminer.php ]; then
    echo "Downloading Adminer to WordPress root..."
    wget -O /var/www/html/adminer.php "https://www.adminer.org/latest-mysql.php"
    chmod 755 /var/www/html/adminer.php
    echo "Adminer downloaded and permissions set in WordPress root."
fi
    php ./wp-cli.phar core install --url=https://${DOMAIN_NAME} --title="${WP_TITLE}" --admin_user=${WP_ADMIN_NAME} --admin_password=${WP_ADMIN_PASS} --admin_email=${WP_ADMIN_EMAIL} --allow-root
    php ./wp-cli.phar user create ${WP_USER_NAME} ${WP_USER_EMAIL} --user_pass=${WP_USER_PASS} --role=author --allow-root
fi

# Install and activate Redis Cache plugin
php ./wp-cli.phar plugin install redis-cache --activate --allow-root
php ./wp-cli.phar config set WP_REDIS_HOST redis --type=constant --allow-root
php ./wp-cli.phar redis enable --allow-root

# Set correct permissions
chown -R www-data:www-data /var/www/html

# Start PHP-FPM in foreground
exec php-fpm7.4 -F
