#!/bin/bash
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "$CLAUDE_PROJECT_DIR"

if [ -f package-lock.json ] || [ -f package.json ]; then
  if command -v npm >/dev/null 2>&1; then
    npm install
  fi
fi

if [ -f pyproject.toml ]; then
  if command -v uv >/dev/null 2>&1; then
    uv sync
  elif command -v poetry >/dev/null 2>&1; then
    poetry install --no-interaction
  elif command -v pip >/dev/null 2>&1; then
    pip install -e .
  fi
elif [ -f requirements.txt ]; then
  if command -v pip >/dev/null 2>&1; then
    pip install -r requirements.txt
  fi
fi

if [ -f Cargo.toml ] && command -v cargo >/dev/null 2>&1; then
  cargo fetch
fi

if [ -f go.mod ] && command -v go >/dev/null 2>&1; then
  go mod download
fi

if [ -f Gemfile ] && command -v bundle >/dev/null 2>&1; then
  bundle install
fi
