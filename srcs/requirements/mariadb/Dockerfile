FROM debian:11

RUN apt-get update -y && apt-get install -y mariadb-server

COPY ./conf/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf
COPY ./tools/mdb.sh /usr/local/bin/mdb.sh

RUN chmod +x /usr/local/bin/mdb.sh

# Expose the default MariaDB port
EXPOSE 3306

# Run the initialization script
CMD ["/usr/local/bin/mdb.sh"]