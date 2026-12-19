# Cerro Largo 360 en Docker

Compose reúne el frontend SvelteKit, la API Hono, PostgreSQL y HAProxy. HAProxy es la entrada HTTPS. PostgreSQL conserva sus datos en el volumen `datos` y las migraciones terminan antes del arranque de la API.

## Configuración

1. Copiá `.env.example` a `.env` y tomá los commits de las imágenes de `versions.env`. Los secretos de cookies y firma deben tener al menos 32 caracteres. Generá valores distintos con `openssl rand -hex 32`. Usá contraseñas hexadecimales para la base, ya que se insertan en la URL de conexión.
2. Guardá el certificado y su clave en `tls/haproxy.pem`. El certificado debe cubrir el nombre de `PUBLIC_HOST`. Guardá la CA que lo firmó en `tls/ca.crt` para que el frontend valide las solicitudes SSR a HAProxy. Usá un certificado propio del entorno de pruebas para `cerrolargo.test`. En pruebas desde el equipo, resolvé ese nombre a `127.0.0.1`.
3. En Git Bash o Linux, ejecutá `bash -c 'set -a; source versions.env; set +a; bash scripts/preparar-imagenes.sh'`. El script descarga las imágenes de GHCR cuando están disponibles y construye los commits indicados cuando hace falta.
4. Ejecutá `docker compose up --build -d --wait`. Consultá el estado con `docker compose ps`.

La acción [Probar Docker Compose](.github/workflows/compose.yml) usa credenciales y un certificado temporales. Se puede ejecutar manualmente para verificar otra pareja de commits. Si GHCR rechaza la publicación, los workflows de frontend y backend conservan cada imagen como un artefacto descargable durante siete días.

Para usar registro y recuperación, configurá Gmail y las claves de Turnstile del dominio autorizado. Para OAuth, configurá el callback en Google. Las cargas y lecturas de archivos requieren un bucket privado de Supabase Storage. Los valores privados viven en el entorno del backend.
