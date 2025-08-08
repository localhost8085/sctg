.PHONY: up down logs lint test format fmt local-api

up:
	docker compose up --build

down:
	docker compose down -v

logs:
	docker compose logs -f

lint:
	ruff check backend tests

format fmt:
	ruff format backend tests

test:
	pytest -q

local-api:
	uvicorn backend.app.main:app --reload
