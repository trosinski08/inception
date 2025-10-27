# filepath: srcs/requirements/nginx/Dockerfile
FROM debian:11

RUN apt -y update && apt install -y nginx openssl

COPY ./tools/script.sh /
RUN chmod +x /script.sh
COPY ./conf/default.conf /etc/nginx/sites-available/default

CMD [ "/script.sh" ]