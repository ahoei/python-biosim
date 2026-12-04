#!/usr/bin/env bash

set -euo pipefail

echo "=================================="
echo " Initializing development environment"
echo "=================================="

echo "User: $(whoami)"
echo "Working directory: $(pwd)"

# Ensure named volume is owned by the non-root user
sudo mkdir -p /data
sudo chown -R "$(id -u):$(id -g)" /data


echo "Data directory:"
ls -ld /data

echo "Git version:"
git --version

# Initialize Python project using uv
echo "Syncing project dependencies and installing package..."

if ! command -v uv &> /dev/null; then
    echo "ERROR: uv is not installed or not available in PATH"
    exit 1
fi

uv sync --all-groups

echo "Python environment:"
uv run python --version

echo "Install git hooks"
uv run pre-commit install

echo "Development environment initialized!"
echo "=================================="
