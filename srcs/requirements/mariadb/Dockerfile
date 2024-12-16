FROM alpine:3.19

RUN apk update && \
    apk upgrade && \
    apk add --no-cache mariadb mariadb-client

COPY ./conf/50-server.cnf /etc/mysql/my.cnf
# COPY ./tools/init.sql /etc/mysql/init.sql
COPY ./tools/mdb.sh /usr/local/bin/mdb.sh

RUN mkdir -p /run/mysqld /var/lib/mysql && \
    chown -R mysql:mysql /run/mysqld /var/lib/mysql && \
    chmod -R 755 /run/mysqld /var/lib/mysql && \
    chmod +x /usr/local/bin/mdb.sh

# Ensure the ownership and permissions are correct
RUN chown -R mysql:mysql /etc/mysql/my.cnf && \
    chmod 644 /etc/mysql/my.cnf && \
    chown mysql:mysql /usr/local/bin/mdb.sh && \
    chmod 755 /usr/local/bin/mdb.sh

CMD ["/usr/local/bin/mdb.sh"]