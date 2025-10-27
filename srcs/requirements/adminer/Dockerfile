FROM debian:11

RUN apt -y update && apt install -y wget php php-mysql

COPY ./tools/script.sh /
RUN chmod +x /script.sh

CMD ["/script.sh"]