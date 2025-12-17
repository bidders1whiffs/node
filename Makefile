SHELL := /bin/bash

NETWORK_ENV ?= .env.mainnet
CLIENT ?= reth

.PHONY: help up up-mainnet up-sepolia down ps logs pull rebuild

help:
	@echo "Targets:"
	@echo "  make up            - Start node (NETWORK_ENV=$(NETWORK_ENV), CLIENT=$(CLIENT))"
	@echo "  make up-mainnet    - Start mainnet (uses .env.mainnet)"
	@echo "  make up-sepolia    - Start sepolia (uses .env.sepolia)"
	@echo "  make down          - Stop containers"
	@echo "  make ps            - Show container status"
	@echo "  make logs          - Follow logs"
	@echo "  make pull          - Pull images"
	@echo "  make rebuild       - Rebuild and start"

up:
	NETWORK_ENV=$(NETWORK_ENV) CLIENT=$(CLIENT) docker compose up --build

up-mainnet:
	NETWORK_ENV=.env.mainnet CLIENT=$(CLIENT) docker compose up --build

up-sepolia:
	NETWORK_ENV=.env.sepolia CLIENT=$(CLIENT) docker compose up --build

down:
	docker compose down

ps:
	docker compose ps

logs:
	docker compose logs -f --tail=200

pull:
	docker compose pull

rebuild:
	NETWORK_ENV=$(NETWORK_ENV) CLIENT=$(CLIENT) docker compose up --build --force-recreate
