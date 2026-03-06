#!/bin/sh
set -e

DATA_DIR="/app/data"

# Ensure at least one catalog file exists before starting
if [ -z "$(ls -A $DATA_DIR 2>/dev/null)" ]; then
  echo "❌ ERROR: No catalog files found in $DATA_DIR"
  echo ""
  echo "Mount your catalog files before starting:"
  echo "  docker compose up"
  echo "  (ensure ./data/catalog.sqlite or ./data/catalog.duckdb exists)"
  exit 1
fi

echo "✅ Catalog files found. Starting openaudit-search-api..."
exec node dist/main.js
