.PHONY: help develop sync test server clean direnv-help

help:
	@echo "Available commands:"
	@echo "  make develop    - Setup development environment"
	@echo "  make sync       - Sync dependencies using uv and install the git hooks"
	@echo "  make test       - Run all tests"
	@echo "  make server     - Start the FastAPI server"
	@echo "  make clean      - Clean up generated files"
	@echo "  make direnv-help - Show direnv help"

develop: sync
	@echo "Development environment ready!"

sync:
	uv sync --locked --project server
	uv run --locked --project server pre-commit install

test:
	cd server && uv run --locked python -m pytest -v

server:
	cd server && uv run --locked python main.py

clean:
	@echo "Cleaning up..."
	@find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	@find . -type f -name "*.pyc" -delete 2>/dev/null || true
	@find . -type f -name "*.pyo" -delete 2>/dev/null || true
	@find . -type f -name ".coverage" -delete 2>/dev/null || true
	@find . -type d -name "*.egg-info" -exec rm -rf {} + 2>/dev/null || true
	@find . -type d -name ".pytest_cache" -exec rm -rf {} + 2>/dev/null || true
	@echo "Clean complete!"

direnv-help:
	@echo "Direnv Help for Autobattler"
	@echo "============================"
	@echo ""
	@echo "Direnv automatically loads environment variables and activates the Python virtual environment."
	@echo ""
	@echo "Common commands:"
	@echo "  direnv allow    - Allow direnv to load the .envrc file"
	@echo "  direnv reload   - Reload the environment"
	@echo "  direnv deny     - Prevent direnv from loading"
	@echo ""
	@echo "If you see errors:"
	@echo "  1. Run 'make sync' to install dependencies"
	@echo "  2. Run 'direnv allow' to reload the environment"
