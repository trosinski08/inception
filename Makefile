# Variables
DOCKER_COMPOSE = docker compose
DOCKER_COMPOSE_FILE = ./srcs/docker-compose.yml
include .env

# Default target
.PHONY: all
all: build up

# Build the Docker containers
.PHONY: build
build:
	@if [ ! -d "${DATA_DIR}/mariadb" ]; then mkdir -p "${DATA_DIR}/mariadb"; fi
	@if [ ! -d "${DATA_DIR}/wordpress" ]; then mkdir -p "${DATA_DIR}/wordpress"; fi
	# Set correct ownership for bind mounts
	sudo chown -R 108:114 "${DATA_DIR}/mariadb" # mysql:mysql UID/GID on Debian 11
	sudo chown -R 33:33 "${DATA_DIR}/wordpress" # www-data:www-data UID/GID on Debian 11
	docker-compose -f ./srcs/docker-compose.yml build

# Start the Docker containers
.PHONY: up
up: build
	@if [ ! -d "${DATA_DIR}/mariadb" ]; then mkdir -p "${DATA_DIR}/mariadb"; fi
	@if [ ! -d "${DATA_DIR}/wordpress" ]; then mkdir -p "${DATA_DIR}/wordpress"; fi
	# Set correct ownership for bind mounts
	sudo chown -R 108:114 "${DATA_DIR}/mariadb" # mysql:mysql UID/GID on Debian 11
	sudo chown -R 33:33 "${DATA_DIR}/wordpress" # www-data:www-data UID/GID on Debian 11
	$(DOCKER_COMPOSE) -f $(DOCKER_COMPOSE_FILE) up -d

# Stop the Docker containers
.PHONY: down
down:
	$(DOCKER_COMPOSE) -f $(DOCKER_COMPOSE_FILE) down

# Restart the Docker containers
.PHONY: restart
restart: down up

# View logs of the Docker containers
.PHONY: logs
logs:
	$(DOCKER_COMPOSE) -f $(DOCKER_COMPOSE_FILE) logs -f

# Clean up Docker environment
.PHONY: clean
clean: down
	$(DOCKER_COMPOSE) -f $(DOCKER_COMPOSE_FILE) rm -f
	docker volume prune -f
	docker system prune -a --volumes