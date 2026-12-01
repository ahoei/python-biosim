
# ===========================================================================
# Project Makefile
# Standardized interface for local development and CI/CD pipelines
# ===========================================================================

.DEFAULT_GOAL := help
SHELL         := /bin/bash

# ---------------------------------------------------------------------------
# Configuration
# ---------------------------------------------------------------------------

PROJECT       ?= project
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
install: ## Install project dependencies
	@echo "[INSTALL] Installing dependencies..."

# ---------------------------------------------------------------------------
# Quality assurance
# ---------------------------------------------------------------------------

.PHONY: lint
lint: ## Run code linting
	@echo "[LINT] Running linter..."

.PHONY: format
format: ## Format source code
	@echo "[FORMAT] Formatting source code..."

.PHONY: test
test: ## Run automated tests
	@echo "[TEST] Running test suite..."

.PHONY: security
security: ## Run security check
	@echo "TODO: Implement security and vulnerability scanning"

# ---------------------------------------------------------------------------
# Build
# ---------------------------------------------------------------------------

.PHONY: build
build: ## Build project artifacts
	@echo "[BUILD] Building project..."

# ---------------------------------------------------------------------------
# Deployment
# ---------------------------------------------------------------------------

.PHONY: publish
publish: ## Publish project artifacts
	@echo "[PUBLISH] Publishing artifacts..."

.PHONY: deploy
deploy: ## Deploy project to target environment
	@echo "[DEPLOY] Deploying to $(ENV)..."

# ---------------------------------------------------------------------------
# Maintenance
# ---------------------------------------------------------------------------

.PHONY: clean
clean: ## Clean generated files and artifacts
	@echo "[CLEAN] Cleaning project..."
