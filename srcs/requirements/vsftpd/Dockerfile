# filepath: srcs/requirements/vsftpd/Dockerfile
FROM debian:11

RUN apt update -y && apt install -y vsftpd

COPY ./tools/script.sh /
RUN chmod +x /script.sh
COPY ./conf/vsftpd.conf /etc/vsftpd/vsftpd.conf

CMD ["/script.sh"]