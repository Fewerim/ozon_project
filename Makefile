.PHONY: catalog-gen catalog-lint catalog-fmt

catalog-gen:
	cd services && buf generate --template catalog/buf.gen.yaml

catalog-lint:
	cd services && buf lint catalog/api/proto

catalog-fmt:
	cd services && buf format catalog/api/proto -w
