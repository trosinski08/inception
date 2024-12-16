FROM alpine:3.19

RUN apk update && \
    apk upgrade && \
    apk add --no-cache php81 php81-fpm php81-mysqli php81-curl php81-json php81-dom php81-exif php81-phar\
	php81-fileinfo php81-mbstring php81-openssl php81-xml php81-zip curl mariadb-client && \
	ln -s /usr/bin/php81 /usr/bin/php && \
	addgroup -S www && \
    adduser -S -G www www-data

COPY ./conf/www.conf /etc/php81/php-fpm.d/www.conf
COPY ./tools/wp_init.sh /usr/local/bin/wp_init.sh
COPY ./tools/wait_mdb.sh /usr/local/bin/wait_mdb.sh

# Ensure the ownership and permissions are correct
RUN chown root:root /etc/php81/php-fpm.d/www.conf && \
    chmod 644 /etc/php81/php-fpm.d/www.conf && \
    chown root:root /usr/local/bin/wp_init.sh /usr/local/bin/wait_mdb.sh && \
    chmod 755 /usr/local/bin/wp_init.sh /usr/local/bin/wait_mdb.sh

CMD ["/usr/local/bin/wp_init.sh"]