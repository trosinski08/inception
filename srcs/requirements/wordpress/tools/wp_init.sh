#!/bin/sh


# Split WORDPRESS_DB_HOST into host and port (allow values like 'mariadb:3306')
DB_HOST="${WORDPRESS_DB_HOST%%:*}"
DB_PORT="${WORDPRESS_DB_HOST##*:}"
# If no port was provided, default to 3306
if [ "${DB_PORT}" = "${WORDPRESS_DB_HOST}" ]; then
  DB_PORT=3306
fi

echo "Waiting for MariaDB at ${DB_HOST}:${DB_PORT} to be ready..."
while ! mysqladmin ping -h "${DB_HOST}" -P "${DB_PORT}" --silent; do
  echo "Waiting for MariaDB to be ready..."
  sleep 2
done

echo "MariaDB is ready. Proceeding with WordPress setup."

cd /var/www/html
# Do NOT remove existing files here. Preserve persisted files in the mounted volume.
# Ensure ownership/permissions allow PHP to write when needed.
chown -R www-data:www-data /var/www/html || true
chmod -R 755 /var/www/html || true


# Download wp-cli if not already present
echo "Proceeding with WordPress."
if [ ! -f wp-cli.phar ]; then
  curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
  chmod +x wp-cli.phar
fi

# Download WordPress core files if not already present
if [ ! -f wp-config.php ]; then
  php -d memory_limit=256M ./wp-cli.phar core download --allow-root
  php -d memory_limit=256M ./wp-cli.phar config create --dbname=${WORDPRESS_DB_NAME} --dbuser=${WORDPRESS_DB_USER} --dbpass=${WORDPRESS_DB_PASSWORD} --dbhost=${WORDPRESS_DB_HOST} --allow-root
fi

# Ustawienie zmiennej HTTP_HOST
export HTTP_HOST=${WP_URL}

# Reset WordPress installation if already installed
# Install WordPress

if php -d memory_limit=256M ./wp-cli.phar core is-installed --allow-root; then
  php -d memory_limit=256M ./wp-cli.phar db reset --yes --allow-root
fi


# Install WordPress
php -d memory_limit=256M ./wp-cli.phar core install --url=${WP_URL} --title="${WP_TITLE}" --admin_user=${WP_ADMIN_NAME} --admin_password=${WP_ADMIN_PASS} --admin_email=${WP_ADMIN_EMAIL} --allow-root
php -d memory_limit=256M ./wp-cli.phar user create ${WP_USER_NAME} ${WP_USER_EMAIL} --user_pass=${WP_USER_PASS} --role=author --allow-root

# Zmiana właściciela katalogu WordPress na użytkownika FTP (jeśli zmienna jest ustawiona)
if [ -n "$FTP_USER" ]; then
  echo "Changing ownership of /var/www/html to $FTP_USER:$FTP_USER for FTP access"
  # Utwórz użytkownika FTP, jeśli nie istnieje
  if ! id -u "$FTP_USER" >/dev/null 2>&1; then
    adduser -D -h /var/www/html -s /bin/false "$FTP_USER"
  fi
  # Ustaw hasło (jeśli podane)
  if [ -n "$FTP_PASS" ]; then
    echo "$FTP_USER:$FTP_PASS" | chpasswd
  fi
  echo "Changing ownership of /var/www/html/wp-content and uploads to $FTP_USER:$FTP_USER for FTP access"
  chown -R "$FTP_USER":"$FTP_USER" /var/www/html/wp-content /var/www/html/wp-content/uploads
else
  echo "FTP_USER is not set, skipping chown for /var/www/html"
fi

# Enable Redis object cache
php -d memory_limit=256M ./wp-cli.phar plugin install redis-cache --activate --allow-root || true
php -d memory_limit=256M ./wp-cli.phar config set WP_REDIS_HOST redis --type=constant --allow-root || true
php -d memory_limit=256M ./wp-cli.phar redis enable --allow-root || true

echo "Script ended with WordPress."

# Start PHP-FPM
php-fpm81 -F