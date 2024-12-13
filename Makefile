# Variables
DOCKER_COMPOSE = docker-compose
DOCKER_COMPOSE_FILE = ./srcs/docker-compose.yml

# Default target
.PHONY: all
all: build up

# Build the Docker containers
.PHONY: build
build:
	$(DOCKER_COMPOSE) -f $(DOCKER_COMPOSE_FILE) build

# Start the Docker containers
.PHONY: up
up:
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

# Execute a shell in the WordPress container
.PHONY: shell-wordpress
shell-wordpress:
	$(DOCKER_COMPOSE) -f $(DOCKER_COMPOSE_FILE) exec wp-php /bin/bash

# Execute a shell in the MariaDB container
.PHONY: shell-mariadb
shell-mariadb:
	$(DOCKER_COMPOSE) -f $(DOCKER_COMPOSE_FILE) exec mariadb /bin/bash

# Execute a shell in the Nginx container
.PHONY: shell-nginx
shell-nginx:
	$(DOCKER_COMPOSE) -f $(DOCKER_COMPOSE_FILE) exec nginx /bin/bash