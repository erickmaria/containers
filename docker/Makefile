
.PHONY: help setup up down

help:
	@echo "Usage:"
	@echo "  make setup     - Setup environment"

setup:
	@touch configs/traefik/acme.json && chmod 600 configs/traefik/acme.json
	@sudo docker network create proxy &> /dev/null
	@sudo docker network create monitoring &> /dev/null
	@sudo docker network create services &> /dev/null

up:
	@sudo docker compose up -d

down:
	@sudo docker compose down --volumes --remove-orphans
