#!/usr/bin/env bash
set -euo pipefail

for sha in "$FRONTEND_SHA" "$BACKEND_SHA"; do
  [[ "$sha" =~ ^[0-9a-f]{40}$ ]] || { echo 'Se necesita un SHA completo por imagen.'; exit 1; }
done

modo=${1:-https}
origen=https://cerrolargo.test:8443
host=cerrolargo.test
dias=1
if [[ "$modo" == local ]]; then
  puerto=${HTTP_PORT:-5173}
  [[ "$puerto" =~ ^[1-9][0-9]{0,4}$ ]] && (( puerto <= 65535 )) ||
    { echo 'HTTP_PORT debe ser un puerto válido.'; exit 1; }
  origen="http://localhost:$puerto"
  host=localhost
  dias=365
fi

umask 077
mkdir -p tls
MSYS_NO_PATHCONV=1 openssl req -x509 -sha256 -newkey rsa:2048 -nodes -days "$dias" \
  -subj '/CN=cerrolargo.test' -addext 'subjectAltName=DNS:cerrolargo.test' \
  -keyout tls/key.pem -out tls/ca.crt
cat tls/ca.crt tls/key.pem > tls/haproxy.pem
chmod 644 tls/ca.crt

cat > .env <<EOF
PUBLIC_HOST=$host
PUBLIC_ORIGIN=$origen
FRONTEND_SHA=$FRONTEND_SHA
BACKEND_SHA=$BACKEND_SHA
POSTGRES_PASSWORD=$(openssl rand -hex 32)
APP_DB_PASSWORD=$(openssl rand -hex 32)
COOKIE_SECRET=$(openssl rand -hex 32)
PROXY_IP_SECRET=$(openssl rand -hex 32)
EOF

if [[ "$modo" == local ]]; then
  cat >> .env <<EOF
COMPOSE_PROJECT_NAME=${COMPOSE_PROJECT_NAME:-cerrolargo360local}
COMPOSE_PATH_SEPARATOR=,
COMPOSE_FILE=compose.yaml,compose.local.yaml
HTTP_PORT=$puerto
EOF
fi
