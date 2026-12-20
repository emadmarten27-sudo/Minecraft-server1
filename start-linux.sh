#!/usr/bin/env bash
set -euo pipefail
if [ ! -f .env ]; then
  cp .env.example .env
  echo "Created .env. Edit it and set a strong RCON_PASSWORD, then run this script again."
  exit 1
fi
docker compose up -d
docker compose logs -f mc
