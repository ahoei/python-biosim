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

echo "Development environment initialized!"
echo "=================================="