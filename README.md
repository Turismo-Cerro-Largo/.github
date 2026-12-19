# Cerro Largo 360 en Docker

Compose reúne el frontend SvelteKit, la API Hono, PostgreSQL y HAProxy. PostgreSQL conserva sus datos en el volumen `datos` y las migraciones terminan antes del arranque de la API.

## Arranque local

Con Git y Docker Compose instalados y Docker iniciado, ejecutá esto desde CMD en Windows.

```cmd
git clone https://github.com/Turismo-Cerro-Largo/.github.git cerrolargo-docker
cd cerrolargo-docker
scripts\iniciar-local.cmd
```

En Git Bash, Linux o macOS, usá `bash scripts/iniciar-local.sh` dentro de la carpeta clonada. Abrí [http://localhost:5173](http://localhost:5173/). Para detener los contenedores y conservar los datos, ejecutá `docker compose stop`.

El primer arranque genera un `.env` local, prepara las imágenes y crea una base vacía. HAProxy escucha en el equipo local. El certificado que genera el script se usa entre contenedores.

Para habilitar integraciones, agregá al `.env` generado las variables correspondientes de [`.env.example`](.env.example). Mapbox, Turnstile, Gmail, Google OAuth y Supabase Storage requieren sus propias credenciales. Si habilitás Google OAuth, registrá `http://localhost:5173/api/auth/google` como URI de redirección autorizada.

## HTTPS con un dominio propio

1. Copiá `.env.example` a `.env` y tomá los commits de las imágenes de `versions.env`. Los secretos de cookies y firma deben tener al menos 32 caracteres. Generá valores distintos con `openssl rand -hex 32`. Usá contraseñas hexadecimales para la base, ya que se insertan en la URL de conexión.
2. Guardá el certificado y su clave en `tls/haproxy.pem`. El certificado debe cubrir el nombre de `PUBLIC_HOST`. Guardá la CA que lo firmó en `tls/ca.crt` para que el frontend valide las solicitudes SSR a HAProxy. Usá un certificado propio del entorno de pruebas para `cerrolargo.test`. En pruebas desde el equipo, resolvé ese nombre a `127.0.0.1`.
3. En Git Bash o Linux, ejecutá `bash -c 'set -a; source versions.env; set +a; bash scripts/preparar-imagenes.sh'`. El script descarga las imágenes de GHCR cuando están disponibles y construye los commits indicados cuando hace falta.
4. Ejecutá `docker compose up --build -d --wait`. Consultá el estado con `docker compose ps`.

La acción [Probar Docker Compose](.github/workflows/compose.yml) comprueba tanto el arranque de localhost como el de HTTPS. Se puede ejecutar manualmente para verificar otra pareja de commits. Si GHCR rechaza la publicación, los workflows de frontend y backend conservan cada imagen como un artefacto descargable durante siete días.
