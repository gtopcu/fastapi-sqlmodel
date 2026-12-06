.DEFAULT_GOAL := help

.PHONY: help install dev migrate test lint format export

help: ## Show this help message with short descriptions
	@awk 'BEGIN {FS = ":.*##"; printf "Available targets:\n"} /^[a-zA-Z_-]+:.*?##/ { printf "  \033[36m%-10s\033[0m %s\n", $$1, $$2 }' $(MAKEFILE_LIST)

install: ## Install project dependencies with uv
	uv sync

dev: ## Run the FastAPI development server with auto-reload
	uv run uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

migrate: ## Apply pending Alembic database migrations
	uv run alembic upgrade head

test: ## Run the pytest test suite
	uv run pytest

lint: ## Check linting and code formatting with Ruff
	uv run ruff check .
	uv run ruff format --check .

format: ## Auto-fix lint issues and format code with Ruff
	uv run ruff check --fix .
	uv run ruff format .

export: ## Export production dependencies to requirements.txt
	uv export --no-hashes --no-dev -o requirements.txt
