FROM debian:11

RUN apt-get update -y && apt-get install -y php-fpm php-mysql curl wget php-cli mariadb-client

# Utwórz katalog dla plików PID PHP-FPM i ustaw uprawnienia
RUN mkdir -p /run/php/ && chown -R www-data:www-data /run/php/

# Kopiujemy plik konfiguracyjny PHP-FPM
COPY ./conf/www.conf /etc/php/7.4/fpm/pool.d/www.conf

# Kopiujemy skrypt startowy
COPY ./tools/script.sh /usr/local/bin/script.sh

# Expose the default PHP-FPM port
EXPOSE 9000

# Uruchamiamy skrypt startowy
CMD ["/usr/local/bin/script.sh"]