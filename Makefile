-include .env
export

.PHONY: help
help: ## Список команд
	@awk -F ':.*## ' '/^[a-zA-Z_-]+:.*## / {printf "%-20s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

.PHONY: db-start
db-start: ## Запустить контейнер с базой данных
	@docker compose up -d --build postgres

.PHONY: ps
ps: ## Проверить статус контейнеров
	@docker compose ps