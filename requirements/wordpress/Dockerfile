FROM debian:latest

RUN apt update && \
    apt upgrade -y && \
    apt install -y php-fpm \
	php-mysqli curl default-mysql-client
    # rm -rf /var/lib/apt/lists/*
	
COPY www.conf /etc/php/8.2/fpm/pool.d/.

COPY wp_init.sh .
COPY wait_mdb.sh .

RUN chmod +x wp_init.sh
RUN chmod +x wait_mdb.sh

# EXPOSE 9000
# RUN ./wait_mdb.sh

# CMD ["./wait_mdb.sh", "./wp_init.sh"]
CMD ["./wp_init.sh"]

# CMD ["php-fpm8.2", "-F"]