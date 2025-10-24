FROM alpine:3.19

RUN apk add --no-cache php81 php81-session php81-mysqli php81-pdo php81-pdo_mysql curl
RUN mkdir -p /var/www/html && \
    curl -L -o /var/www/html/index.php https://www.adminer.org/latest.php

EXPOSE 8080

CMD ["php81", "-S", "0.0.0.0:8080", "-t", "/var/www/html"]