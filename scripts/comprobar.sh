#!/usr/bin/env bash
set -euo pipefail

origen=https://cerrolargo.test:8443
curl_local=(curl --silent --show-error --max-time 15 --cacert tls/ca.crt
  --resolve cerrolargo.test:8443:127.0.0.1)
temporal=$(mktemp -d)
trap 'rm -rf "$temporal"' EXIT

"${curl_local[@]}" --fail --retry 12 --retry-delay 2 --retry-all-errors \
  -D "$temporal/headers" "$origen/" -o "$temporal/portada"
grep -qi '^content-security-policy:' "$temporal/headers"
grep -qi 'Cerro Largo' "$temporal/portada"

"${curl_local[@]}" --fail "$origen/api/categorias" -o "$temporal/catalogo"
node -e 'if (!Array.isArray(JSON.parse(require("fs").readFileSync(process.argv[1], "utf8")))) process.exit(1)' "$temporal/catalogo"

estado=$("${curl_local[@]}" -o /dev/null -w '%{http_code}' "$origen/api/auth/check")
test "$estado" = 401

estado=$("${curl_local[@]}" -o "$temporal/login" -w '%{http_code}' \
  -H "Origin: $origen" -H 'x-cl360-ip-signature: invalid' \
  -F 'email=docker-probe@example.invalid' -F 'password=PruebaLocal123' "$origen/api/auth/login")
test "$estado" = 400
grep -q 'TURNSTILE_INVALID' "$temporal/login"

estado=$("${curl_local[@]}" -o /dev/null -w '%{http_code}' \
  -H 'Origin: https://otro-origen.invalid' -F 'email=docker-probe@example.invalid' "$origen/api/auth/login")
test "$estado" = 403

docker compose exec -T backend node --input-type=module -e '
const response = await fetch("http://127.0.0.1:4000/api/auth/login", { method: "POST" });
if (response.status !== 503) process.exit(1);
'
docker compose exec -T db psql -U postgres -d turismo -Atc \
  'SELECT count(*) > 0 FROM cl360_privado.limites' | grep -qx t

for servicio in db backend frontend; do
  contenedor=$(docker compose ps -q "$servicio")
  publicados=$(docker inspect --format '{{range .HostConfig.PortBindings}}{{println .}}{{end}}' "$contenedor")
  test -z "$publicados"
done

echo 'Portada, CSP, catálogo, sesión, firma, origen, limitador y red privada verificados.'
