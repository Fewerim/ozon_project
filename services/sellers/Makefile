-include .env
export

.PHONY: help
help: ## Список команд
	@awk -F ':.*## ' '/^[a-zA-Z_-]+:.*## / {printf "%-20s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

.PHONY: migration-create
migration-create: ## Создать миграцию с помощью goose
	$(if $(name),,$(error "Name migration is required, example: make migration-create name=add_users_table"))
	@goose -dir ${MIGRATIONS_DIR} create -s $(name) sql

.PHONY: migration-up
migration-up: ## Применить миграции к базе данных
	@goose -dir ${MIGRATIONS_DIR} postgres -table ${GOOSE_TABLE} "postgres://${DB_USER}:${DB_PASSWORD}@${DB_HOST}:${DB_PORT}/${DB_NAME}?sslmode=disable" up

.PHONY: migration-down
migration-down: ## Отменить последние миграции
	@goose -dir ${MIGRATIONS_DIR} postgres -table ${GOOSE_TABLE} "postgres://${DB_USER}:${DB_PASSWORD}@${DB_HOST}:${DB_PORT}/${DB_NAME}?sslmode=disable" down

.PHONY: migration-status
migration-status: ## Проверить статус миграций
	@goose -dir ${MIGRATIONS_DIR} postgres -table ${GOOSE_TABLE} "postgres://${DB_USER}:${DB_PASSWORD}@${DB_HOST}:${DB_PORT}/${DB_NAME}?sslmode=disable" status

.PHONY: gen lint fmt

gen:
	buf generate --template buf.gen.yaml

lint:
	buf lint api/proto

fmt:
	buf format api/proto -w