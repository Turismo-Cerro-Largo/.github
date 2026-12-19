#!/usr/bin/env bash
set -euo pipefail

origen=${1:-https://cerrolargo.test:8443}
curl_local=(curl --silent --show-error --max-time 15)
if [[ "$origen" == https://cerrolargo.test:8443 ]]; then
  curl_local+=(--cacert tls/ca.crt --resolve cerrolargo.test:8443:127.0.0.1)
fi
temporal=$(mktemp -d)
trap 'rm -rf "$temporal"' EXIT
trap 'echo "Falló la comprobación de ${paso:-inicio}."' ERR

paso='portada SSR y CSP'
"${curl_local[@]}" --fail --retry 12 --retry-delay 2 --retry-all-errors \
  -D "$temporal/headers" "$origen/" -o "$temporal/portada"
grep -qi '^content-security-policy:' "$temporal/headers"
grep -qi 'Cerro Largo' "$temporal/portada"

paso='contrato del catálogo'
"${curl_local[@]}" --fail "$origen/api/categorias" -o "$temporal/catalogo"
node -e '
const resultado = JSON.parse(require("fs").readFileSync(process.argv[1], "utf8"));
if (!Array.isArray(resultado.categorias) || resultado.total !== resultado.categorias.length) {
  process.exit(1);
}
' "$temporal/catalogo"

paso='sesión sin cookie'
estado=$("${curl_local[@]}" -o /dev/null -w '%{http_code}' "$origen/api/auth/check")
echo "Sesión sin cookie: HTTP $estado"
test "$estado" = 401

paso='firma de IP y Turnstile'
estado=$("${curl_local[@]}" -o "$temporal/login" -w '%{http_code}' \
  -H "Origin: $origen" -H 'x-cl360-ip-signature: invalid' \
  -F 'email=docker-probe@example.invalid' -F 'password=PruebaLocal123' "$origen/api/auth/login")
echo "Autenticación a través de HAProxy: HTTP $estado"
test "$estado" = 400
grep -q 'TURNSTILE_INVALID' "$temporal/login"

paso='rechazo de orígenes ajenos'
estado=$("${curl_local[@]}" -o /dev/null -w '%{http_code}' \
  -H 'Origin: https://otro-origen.invalid' -F 'email=docker-probe@example.invalid' "$origen/api/auth/login")
echo "Autenticación desde otro origen: HTTP $estado"
test "$estado" = 403

paso='rechazo de solicitudes sin firma'
docker compose exec -T backend node --input-type=module -e '
const response = await fetch("http://127.0.0.1:4000/api/auth/login", { method: "POST" });
if (response.status !== 503) process.exit(1);
'
paso='contador persistente del limitador'
docker compose exec -T db psql -U postgres -d turismo -Atc \
  'SELECT count(*) > 0 FROM cl360_privado.limites' | grep -qx t

paso='puertos privados'
for servicio in db backend frontend; do
  contenedor=$(docker compose ps -q "$servicio")
  publicados=$(docker inspect --format '{{range .HostConfig.PortBindings}}{{println .}}{{end}}' "$contenedor")
  test -z "$publicados"
done

echo 'Portada, CSP, catálogo, sesión, firma, origen, limitador y red privada verificados.'
