.PHONY: gen lint fmt

gen:
	buf generate --template buf.gen.yaml

lint:
	buf lint api/proto

fmt:
	buf format api/proto -w
