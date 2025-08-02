.PHONY: help deps dev test lint docker-build docker-run

help:
	@echo "Available commands:"
	@echo "  make deps        Install dependencies"
	@echo "  make dev         Run in development mode"
	@echo "  make test        Run tests"
	@echo "  make lint        Run linting"
	@echo "  make docker-*    Docker commands"

deps:
	pip install -r requirements.txt
	pip install -r requirements-dev.txt

dev:
	uvicorn src.main:app --reload --host 0.0.0.0 --port 8080

test:
	pytest -v --cov=src tests/

lint:
	black src/ tests/
	isort src/ tests/
	flake8 src/ tests/

docker-build:
	docker build -t $(SERVICE_NAME) .

docker-run:
	docker run -p 8080:8080 --env-file .env $(SERVICE_NAME)
