#!/usr/bin/env bash
set -euo pipefail

for sha in "$FRONTEND_SHA" "$BACKEND_SHA"; do
  [[ "$sha" =~ ^[0-9a-f]{40}$ ]] || { echo 'Se necesita un SHA completo por imagen.'; exit 1; }
done

umask 077
mkdir -p tls
MSYS_NO_PATHCONV=1 openssl req -x509 -sha256 -newkey rsa:2048 -nodes -days 1 \
  -subj '/CN=cerrolargo.test' -addext 'subjectAltName=DNS:cerrolargo.test' \
  -keyout tls/key.pem -out tls/ca.crt
cat tls/ca.crt tls/key.pem > tls/haproxy.pem
chmod 644 tls/ca.crt

cat > .env <<EOF
PUBLIC_HOST=cerrolargo.test
PUBLIC_ORIGIN=https://cerrolargo.test:8443
FRONTEND_SHA=$FRONTEND_SHA
BACKEND_SHA=$BACKEND_SHA
POSTGRES_PASSWORD=$(openssl rand -hex 32)
APP_DB_PASSWORD=$(openssl rand -hex 32)
COOKIE_SECRET=$(openssl rand -hex 32)
PROXY_IP_SECRET=$(openssl rand -hex 32)
EOF
