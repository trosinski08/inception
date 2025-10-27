#!/bin/bash

# Generate SSL certificate if not present
if [ ! -f /etc/ssl/certs/nginx-selfsigned.crt ]; then
    openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
        -keyout /etc/ssl/private/nginx-selfsigned.key \
        -out /etc/ssl/certs/nginx-selfsigned.crt \
        -subj "/C=PL/ST=Mazowieckie/L=Warsaw/O=42 Warsaw/OU=Inception/CN=${DOMAIN_NAME}"
fi

# Start Nginx in foreground
exec nginx -g "daemon off;"
