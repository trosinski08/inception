FROM debian:latest

RUN apt update && \
    apt upgrade -y && \
    apt install -y php-fpm \
	php-mysqli curl
    # rm -rf /var/lib/apt/lists/*
	
COPY www.conf /etc/php/8.2/fpm/pool.d/.

COPY wp_init.sh .

RUN chmod +x wp_init.sh

# EXPOSE 9000

CMD ["./wp_init.sh"]
# CMD ["php-fpm8.2", "-F"]