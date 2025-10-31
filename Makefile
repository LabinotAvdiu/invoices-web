.PHONY: up install down clean build

up:
	docker compose up -d

install:
	docker compose run --rm web npm install

down:
	docker compose down

clean:
	docker compose down -v

build:
	docker compose build

logs:
	docker compose logs -f web

