-- +goose Up
CREATE SCHEMA IF NOT EXISTS sellers;

-- +goose Down
DROP SCHEMA IF EXISTS sellers;
