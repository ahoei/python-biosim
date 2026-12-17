
# ===========================================================================
# Project Makefile
# Standardized interface for local development and CI/CD pipelines
# ===========================================================================

.DEFAULT_GOAL := help
SHELL         := /bin/bash
.SHELLFLAGS   := -eu -o pipefail -c

# ---------------------------------------------------------------------------
# Configuration
# ---------------------------------------------------------------------------

PROJECT       ?= python-project
ENV           ?= development
VERSION       ?= latest


# ---------------------------------------------------------------------------
# Help
# ---------------------------------------------------------------------------

.PHONY: help
help: ## Show available commands
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) \
	    | awk 'BEGIN {FS = ":.*?## "}; \
	    {printf "\033[36m%-18s\033[0m %s\n", $$1, $$2}'

# ---------------------------------------------------------------------------
# Dependencies
# ---------------------------------------------------------------------------

.PHONY: install
install: ## Install project and development dependencies
	@echo "[INSTALL] Installing dependencies..."
	uv sync --all-groups

.PHONY: lock
lock: ## Update dependency lockfile
	@echo "[LOCK] Updating dependencies..."
	uv lock

.PHONY: sync
sync: ## Install dependencies using the committed lockfile
	@echo "[SYNC] Synchronizing locked dependencies..."
	uv sync --locked --all-groups

# ---------------------------------------------------------------------------
# Quality assurance
# ---------------------------------------------------------------------------

.PHONY: lint
lint: ## Run Ruff lint checks
	@echo "[LINT] Running Ruff..."
	uv run ruff check .

.PHONY: format
format: ## Format source code
	@echo "[FORMAT] Formatting source code..."
	uv run ruff format .

.PHONY: format-check
format-check: ## Check formatting without modifying files
	@echo "[FORMAT] Checking formatting..."
	uv run ruff format --check .

.PHONY: check
check: ## Run complete Tox validation
	@echo "[CHECK] Running Tox..."
	uv run tox

.PHONY: typechck
typecheck: ## Static type checking
	@echo "[TYPECHECK] Running Pyright..."
	uv run pyright

# ---------------------------------------------------------------------------
# Testing
# ---------------------------------------------------------------------------

.PHONY: test
test: ## Run automated tests with coverage
	@echo "[TEST] Running test suite..."
	uv run pytest --cov=src --cov-report=term-missing

.PHONY: coverage
coverage: ## Generate HTML coverage report
	uv run pytest --cov=src --cov-report=term-missing --cov-report=html

# ---------------------------------------------------------------------------
# Security
# ---------------------------------------------------------------------------

.PHONY: security
security: ## Run security checks
	@echo "Running security checks..."
	uv run pre-commit run gitleaks --all-files
	uv run pre-commit run bandit --all-files
	@echo "Security checks completed successfully."


# ---------------------------------------------------------------------------
# Build
# ---------------------------------------------------------------------------

.PHONY: build
build: ## Build Python distribution artifacts
	@echo "[BUILD] Building project..."
	rm -rf dist/
	uv build --out-dir dist/
	@echo "[BUILD] Distribution artifacts created:"
	@ls -lh dist/

# ---------------------------------------------------------------------------
# Deployment
# ---------------------------------------------------------------------------

.PHONY: release
release: ## Run semantic release
	@echo "[RELEASE] Creating release..."
	uv run semantic-release version

.PHONY: publish
publish: ## Publish project artifacts
	@echo "[PUBLISH] Publishing artifacts..."
	uv publish

# ---------------------------------------------------------------------------
# Maintenance
# ---------------------------------------------------------------------------

.PHONY: clean
clean: ## Clean generated files and artifacts
	@echo "[CLEAN] Cleaning project..."
	rm -rf .tox .pytest_cache .ruff_cache .coverage htmlcov
	rm -rf build dist *.egg-info
	find . -type d -name __pycache__ -exec rm -rf {} +
