.PHONY: certs up down smoke

certs:
	./scripts/gen-certs.sh

up: certs
	docker compose up -d

down:
	docker compose down

smoke:
	./scripts/smoke.sh
