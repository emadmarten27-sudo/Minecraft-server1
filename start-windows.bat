@echo off
if not exist .env (
  copy .env.example .env
  echo Edit .env and set a strong RCON_PASSWORD, then run this file again.
  pause
  exit /b 1
)
docker compose up -d
docker compose logs -f mc
pause
