FROM debian:latest

RUN apt update && \
    apt upgrade -y && \
    apt install -y php-fpm \
	php-mysqli curl default-mysql-client
	
COPY ./conf/www.conf /etc/php/8.2/fpm/pool.d/.

COPY ./tools/wp_init.sh .
COPY ./tools/wait_mdb.sh .

RUN chmod +x wp_init.sh
RUN chmod +x wait_mdb.sh

CMD ["./wp_init.sh"]
