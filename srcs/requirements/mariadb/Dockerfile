FROM debian:latest

RUN apt update && \
    apt upgrade -y && \
    apt install -y mariadb-server

COPY ./conf/50-server.cnf /etc/mysql/mariadb.conf.d/.
	
COPY ./tools/init.sql /etc/mysql/init.sql
COPY ./tools/mdb.sh .

RUN mkdir /run/mysqld && chmod +x ./mdb.sh

CMD [ "./mdb.sh" ]
