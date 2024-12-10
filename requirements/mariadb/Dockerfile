FROM debian:latest

RUN apt update && apt -y upgrade && apt install -y mariadb-server

COPY 50-server.cnf /etc/mysql/mariadb.conf.d/.

RUN mkdir /run/mysqld

CMD [ "mysqld" ]

