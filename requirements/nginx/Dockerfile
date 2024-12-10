FROM debian:latest

RUN apt update && apt upgrade && apt install -y nginx

# RUN mkdir -p /etc/nginx/ssl

COPY default /etc/nginx/sites-available/.

CMD [ "nginx", "-g", "daemon off;" ]
