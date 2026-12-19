#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

if ! command -v docker > /dev/null && [[ -x '/c/Program Files/Docker/Docker/resources/bin/docker.exe' ]]; then
  export PATH="/c/Program Files/Docker/Docker/resources/bin:$PATH"
fi
docker info --format '{{.ServerVersion}}' > /dev/null
docker compose version --short

if [[ ! -f .env ]]; then
  frontend=${FRONTEND_SHA:-}
  backend=${BACKEND_SHA:-}
  source versions.env
  export FRONTEND_SHA="${frontend:-$FRONTEND_SHA}"
  export BACKEND_SHA="${backend:-$BACKEND_SHA}"
  bash scripts/entorno-ci.sh local
fi

if ! grep -q '^COMPOSE_FILE=compose.yaml,compose.local.yaml$' .env; then
  echo 'El .env existente no selecciona Compose local. Para una instalación nueva, usá un clon limpio.'
  exit 1
fi

configuracion=$(docker compose config --environment)
export FRONTEND_SHA=$(sed -n 's/^FRONTEND_SHA=//p' <<< "$configuracion")
export BACKEND_SHA=$(sed -n 's/^BACKEND_SHA=//p' <<< "$configuracion")
origen=$(sed -n 's/^PUBLIC_ORIGIN=//p' <<< "$configuracion")
unset configuracion

bash scripts/preparar-imagenes.sh
docker compose up --build -d --wait --wait-timeout 180
echo "Cerro Largo 360 está disponible en $origen"
