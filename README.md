<div align="center">
  <a href="https://cerrolargo360.vercel.app/">
    <img src="https://raw.githubusercontent.com/Turismo-Cerro-Largo/frontend/0ef5471a55d74b6c48723d4df3b16e17c511caed/static/SEO/logo-seo-1080.png" width="170" height="170" alt="Logo de Cerro Largo 360">
  </a>
  <h1>Cerro Largo 360</h1>
  <p><strong>Una guía turística para recorrer Cerro Largo, Uruguay.</strong></p>
  <p>
    <a href="https://cerrolargo360.vercel.app/">Visitar el portal</a> ·
    <a href="https://cerrolargo360.vercel.app/mapa">Explorar el mapa</a> ·
    <a href="#equipo">Conocer al equipo</a> ·
    <a href="#arranque-local">Ejecutar en local</a>
  </p>
</div>

## El proyecto

Cerro Largo 360 reúne los lugares, las localidades, los eventos y los servicios del departamento en un portal pensado para visitantes y residentes.

## El problema

Planificar una salida implica buscar en varios sitios qué lugares visitar, cuándo hay eventos y cómo llegar. Los organizadores también necesitan una forma de publicar sus actividades para que aparezcan junto con la oferta turística del departamento.

## La solución

- **Explorá el departamento** con un mapa interactivo que permite buscar lugares y eventos, filtrar por categoría y localidad, y abrir fichas con fotos y reseñas.
- **Organizá tu visita** con la agenda, los horarios de ómnibus y el reproductor de radios locales.
- **Publicá actividades** desde el panel de organizadores. El equipo administrador revisa los eventos antes de que aparezcan en el portal.

## Equipo

| Integrante | Rol |
| --- | --- |
| **Julio Herrera** | Liderazgo del proyecto, frontend y seguridad |
| **Mauricio Santana** | Base de datos |
| **Victor Camano** | Backend |
| **Carlos Morales** | Backend y pruebas |
| **Regina Valeiron** | Documentación y diagramas |
| **Tania Guzzo** | Documentación y diseño UX/UI |

## Sección técnica

El [frontend](https://github.com/Turismo-Cerro-Largo/frontend) renderiza las páginas públicas con SSR y consulta al [backend por una API REST](https://github.com/Turismo-Cerro-Largo/backend). La API se organiza por recursos y separa rutas, controladores, servicios y repositorios. La portada y los paneles comparten recursos como eventos y lugares.

### Aplicación y datos

| Tecnología | Uso en el proyecto |
| --- | --- |
| <img src="https://svgl.app/library/svelte.svg" width="20" height="20" alt=""> **SvelteKit y Svelte 5** | Rutas, renderizado del servidor, portal y paneles. |
| <img src="https://svgl.app/library/typescript.svg" width="20" height="20" alt=""> **TypeScript** | Tipos para el frontend y el backend. |
| <img src="https://svgl.app/library/tailwindcss.svg" width="20" height="20" alt=""> **Tailwind CSS** | Estilos y diseño adaptable a móviles. |
| <img src="https://svgl.app/library/hono.svg" width="20" height="20" alt=""> **Hono** | API REST, rutas y validaciones de acceso. |
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://svgl.app/library/prisma_dark.svg"><img src="https://svgl.app/library/prisma.svg" width="20" height="20" alt=""></picture> **Prisma** | Consultas a la base de datos y migraciones. |
| <img src="https://svgl.app/library/postgresql.svg" width="20" height="20" alt=""> **PostgreSQL** | Catálogo turístico, cuentas, sesiones y reseñas. |
| <img src="https://svgl.app/library/supabase.svg" width="20" height="20" alt=""> **Supabase** | PostgreSQL en producción y almacenamiento de archivos en Storage. |
| **Mapbox GL JS** y **Radio Browser** | Mapa interactivo y catálogo de emisoras. |

### Infraestructura

| Tecnología | Uso en el proyecto |
| --- | --- |
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://svgl.app/library/vercel_dark.svg"><img src="https://svgl.app/library/vercel.svg" width="20" height="20" alt=""></picture> **Vercel** | Alojamiento del frontend. |
| <img src="https://svgl.app/library/cloudflare.svg" width="20" height="20" alt=""> **Cloudflare** | Workers ejecuta la API. Hyperdrive conecta con PostgreSQL, Durable Objects lleva los límites de solicitudes y Turnstile protege formularios. |
| <img src="https://svgl.app/library/nodejs.svg" width="20" height="20" alt=""> **Node.js** | Ejecuta el frontend y la API en Docker. |
| <img src="https://svgl.app/library/docker.svg" width="20" height="20" alt=""> **Docker Compose** y **HAProxy** | Levantan la aplicación y PostgreSQL en local. HAProxy recibe el tráfico del navegador y lo dirige al frontend o a la API. |
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://svgl.app/library/github_dark.svg"><img src="https://svgl.app/library/github_light.svg" width="20" height="20" alt=""></picture> **GitHub Actions** | Ejecuta verificaciones, construye imágenes Docker y prueba el arranque completo. |

Logos de tecnologías por [SVGL](https://svgl.app/).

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
