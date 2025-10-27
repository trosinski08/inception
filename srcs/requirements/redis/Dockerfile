# filepath: srcs/requirements/redis/Dockerfile
FROM debian:11

RUN apt-get -y update && apt install -y redis-server

RUN sed -i -r "s/bind 127.0.0.1/#bind 127.0.0.1/" /etc/redis/redis.conf
RUN echo "maxmemory 256mb" >> /etc/redis/redis.conf
RUN echo "maxmemory-policy allkeys-lru" >> /etc/redis/redis.conf

CMD ["redis-server", "--protected-mode", "no"]