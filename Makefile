.PHONY: setup test lint typecheck format check

setup:
	uv sync

test:
	uv run pytest

lint:
	uv run ruff check .
	uv run ruff format --check .

typecheck:
	uv run mypy

format:
	uv run ruff format .
	uv run ruff check --fix .

check: lint typecheck test
