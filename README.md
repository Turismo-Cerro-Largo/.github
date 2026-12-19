# Cerro Largo 360 en Docker

Compose reúne el frontend SvelteKit, la API Hono, PostgreSQL y HAProxy. PostgreSQL conserva sus datos en el volumen `datos` y las migraciones terminan antes del arranque de la API.

## Arranque local

Con Git y Docker Compose instalados y Docker iniciado, ejecutá esto desde CMD en Windows.

```cmd
git clone https://github.com/Turismo-Cerro-Largo/.github.git cerrolargo-docker
cd cerrolargo-docker
copy .env.example .env
docker compose up -d
```

En Git Bash, Linux o macOS, usá `cp .env.example .env` para hacer la copia. Si ya tenés un `.env` propio, pegalo en la carpeta al lado de `compose.yaml`.

Abrí [http://localhost:5173](http://localhost:5173/). En el primer arranque Compose construye las imágenes de los commits indicados en el `.env`, genera el certificado interno y prepara una base vacía. Podés ver el estado con `docker compose ps` y detener los contenedores con `docker compose stop`.

El ejemplo trae claves de prueba para localhost. Mapbox, Turnstile, Gmail, Google OAuth y Supabase Storage se habilitan con sus propias credenciales en el `.env`. Si habilitás Google OAuth, registrá `http://localhost:5173/api/auth/google` como URI de redirección autorizada.

## HTTPS opcional

1. Configurá `PUBLIC_HOST` y `PUBLIC_ORIGIN` con tu dominio y URL HTTPS. Elegí secretos propios para la base, la sesión y la firma de IP. Podés generarlos con `openssl rand -hex 32`.
2. Guardá el certificado y su clave en `tls/haproxy.pem` y la CA en `tls/ca.crt`.
3. Ejecutá `docker compose -f compose.yaml -f compose.https.yaml up -d`.

La acción [Probar Docker Compose](.github/workflows/compose.yml) comprueba el arranque en localhost y por HTTPS. Se puede ejecutar manualmente para verificar otra pareja de commits.
