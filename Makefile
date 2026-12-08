.DEFAULT_GOAL := help

.PHONY: help install dev run migrate test lint format export login logout whoami deploy logs env-list

help: ## Show this help message with short descriptions
	@awk 'BEGIN {FS = ":.*##"; printf "Available targets:\n"} /^[a-zA-Z_-]+:.*?##/ { printf "  \033[36m%-12s\033[0m %s\n", $$1, $$2 }' $(MAKEFILE_LIST)

install: ## Install project dependencies with uv
	uv sync

dev: ## Run the FastAPI app in development mode with auto-reload
	uv run fastapi dev app/main.py --host 0.0.0.0 --port 8000

run: ## Run the FastAPI app locally in production mode
	uv run fastapi run app/main.py --host 0.0.0.0 --port 8000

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

login: ## Log in to FastAPI Cloud
	uv run fastapi login

logout: ## Log out from FastAPI Cloud
	uv run fastapi cloud logout

whoami: ## Show the currently logged-in FastAPI Cloud user
	uv run fastapi cloud whoami

deploy: ## Deploy the app to FastAPI Cloud
	uv run fastapi deploy

logs: ## Stream logs from the deployed FastAPI Cloud app
	uv run fastapi cloud logs

env-list: ## List FastAPI Cloud environment variables
	uv run fastapi cloud env list
