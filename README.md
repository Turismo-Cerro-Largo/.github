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
    <a href="#tecnologías">Ver tecnologías</a> ·
    <a href="#arranque-local">Ejecutar en local</a>
  </p>
</div>

## El proyecto

Cerro Largo 360 reúne los lugares, las localidades, los eventos y los servicios del departamento en un portal pensado para visitantes y residentes. Desde el mapa se puede elegir una localidad, descubrir destinos cercanos y consultar información para decidir qué visitar. La agenda, las radios y los horarios de transporte completan la información para preparar el viaje.

## El problema

Planificar una salida implica buscar en varios sitios qué lugares visitar, cuándo hay eventos y cómo llegar. Los organizadores también necesitan una forma de publicar sus actividades para que aparezcan junto con la oferta turística del departamento.

## La solución

- **Explorá el departamento** con un mapa interactivo que permite buscar lugares y eventos, filtrar por categoría y localidad, y abrir fichas con fotos y reseñas.
- **Organizá tu visita** con la agenda, los horarios de ómnibus y el reproductor de radios locales.
- **Publicá actividades** desde el panel de organizadores. El equipo administrador revisa los eventos antes de que aparezcan en el portal.
- **Participá como turista** guardando lugares favoritos y dejando reseñas. También podés compartir fichas de lugares, localidades y eventos con una vista previa.

## Equipo

| Integrante | Rol | GitHub |
| --- | --- | --- |
| **Julio Herrera** | Liderazgo del proyecto, frontend y seguridad | [@JulioHerrera04](https://github.com/JulioHerrera04) |
| **Mauricio Santana** | Base de datos | [@Mauri429](https://github.com/Mauri429) |
| **Victor Camano** | Backend | [@victorchagas23](https://github.com/victorchagas23) |
| **Carlos Morales** | Backend y pruebas | [@baa4ts](https://github.com/baa4ts) · [@cg-morales](https://github.com/cg-morales) |
| **Regina Valeiron** | Documentación y diagramas | [@gruporedes1](https://github.com/gruporedes1) |
| **Tania Guzzo** | Documentación y diseño UX/UI | [@guzzotania11-ops](https://github.com/guzzotania11-ops) |

## Sección técnica

El [frontend](https://github.com/Turismo-Cerro-Largo/frontend) renderiza las páginas públicas en el servidor y consulta al [backend por una API REST](https://github.com/Turismo-Cerro-Largo/backend). La API se organiza por recursos con rutas, controladores, servicios y repositorios. La portada y los paneles comparten recursos como eventos y lugares, con permisos según el rol.

### Tecnologías

#### Frontend y experiencia web

| Tecnología | Uso en el proyecto |
| --- | --- |
| <img src="https://svgl.app/library/svelte.svg" width="20" height="20" alt=""> **SvelteKit y Svelte 5** | Rutas, renderizado del servidor, portal y paneles. |
| <img src="https://svgl.app/library/typescript.svg" width="20" height="20" alt=""> **TypeScript** | Tipos para el frontend y el backend. |
| <img src="https://svgl.app/library/vite.svg" width="20" height="20" alt=""> **Vite** | Servidor de desarrollo y compilación del frontend con el plugin de Svelte. |
| <img src="https://svgl.app/library/tailwindcss.svg" width="20" height="20" alt=""> **Tailwind CSS** | Diseño adaptable a móviles, con Forms y Typography. |
| **SVG y Phosphor Icons** | Íconos de interfaz y marcadores personalizables del catálogo. |
| **Mapbox GL JS** | Mapa interactivo, marcadores y selección de coordenadas. |
| **OpenStreetMap y Nominatim** | Geocodificación inversa para sugerir direcciones en los formularios. |
| **Radio Browser y audio HTML5** | Catálogo de emisoras y reproducción continua al navegar. |
| **Open Graph, X Cards, Schema.org y JSON-LD** | Vistas previas al compartir enlaces y datos estructurados para buscadores. |
| **Sitemap XML, RSS y Google Search Console** | Descubrimiento de páginas, canales de contenido y seguimiento de la indexación. |

#### API, seguridad y datos

| Tecnología | Uso en el proyecto |
| --- | --- |
| <img src="https://svgl.app/library/hono.svg" width="20" height="20" alt=""> **Hono y su adaptador para Node.js** | API REST, enrutamiento, middleware y ejecución local. |
| <img src="https://svgl.app/library/zod.svg" width="20" height="20" alt=""> **Zod** | Validación de entradas y configuración del backend. |
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://svgl.app/library/prisma_dark.svg"><img src="https://svgl.app/library/prisma.svg" width="20" height="20" alt=""></picture> **Prisma, Prisma Migrate y Prisma Studio** | Acceso tipado a datos, historial de esquema e inspección de la base. |
| <img src="https://svgl.app/library/postgresql.svg" width="20" height="20" alt=""> **PostgreSQL y node-postgres (`pg`)** | Persistencia del catálogo, cuentas, sesiones y reseñas en producción y Docker. |
| **MySQL y adaptador Prisma para MariaDB** | Base compatible con MySQL en la rama de desarrollo `loca`. |
| <img src="https://svgl.app/library/supabase.svg" width="20" height="20" alt=""> **Supabase y Supabase Storage** | PostgreSQL administrado y almacenamiento de archivos en un bucket privado. |
| **Argon2id, Noble Hashes y `node:crypto`** | Hash de contraseñas, hash de identificadores y firma HMAC de solicitudes del proxy. |
| **Cookies HttpOnly y sesiones en base de datos** | Identificación del usuario y revocación de sesiones desde el servidor. |
| **CORS, CSRF y Content Security Policy** | Control de orígenes y protección de las peticiones y de los recursos que carga la página. |
| **Cloudflare Turnstile y Siteverify** | Widget en el formulario y validación de su token en el servidor. |
| <img src="https://svgl.app/library/google.svg" width="20" height="20" alt=""> **Google OAuth 2.0 y Hono OAuth Providers** | Inicio de sesión con Google. |
| <img src="https://svgl.app/library/gmail.svg" width="20" height="20" alt=""> **Nodemailer, Gmail y SMTP con TLS** | Correos de verificación y recuperación de cuenta. |
| **xmldom** | Lectura de SVG para validar los íconos de categoría. |

#### Ejecución y despliegue

| Tecnología | Uso en el proyecto |
| --- | --- |
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://svgl.app/library/vercel_dark.svg"><img src="https://svgl.app/library/vercel.svg" width="20" height="20" alt=""></picture> **Vercel y `adapter-vercel`** | Frontend SSR en producción y proxy de las solicitudes a la API. |
| <img src="https://svgl.app/library/cloudflare.svg" width="20" height="20" alt=""> **Cloudflare Workers y Wrangler** | Ejecución y despliegue de la API con compatibilidad de Node.js. |
| **Cloudflare Hyperdrive** | Gestión de las conexiones del Worker a PostgreSQL en Supabase. |
| **Cloudflare Durable Objects** | Contadores de solicitudes por IP y cuenta en producción. |
| **Cloudflare Web Analytics** | Métricas de navegación del portal. |
| <img src="https://svgl.app/library/nodejs.svg" width="20" height="20" alt=""> **Node.js y `adapter-node`** | Ejecución en Docker de la API y del servidor SvelteKit. |
| <img src="https://svgl.app/library/docker.svg" width="20" height="20" alt=""> **Docker, BuildKit y Docker Compose** | Construcción de imágenes y arranque local de la aplicación, PostgreSQL y el proxy. |
| <img src="https://svgl.app/library/lua.svg" width="20" height="20" alt=""> **HAProxy, Lua y OpenSSL** | Entrada HTTP local, firma de IP y certificado TLS interno. |
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://svgl.app/library/github_dark.svg"><img src="https://svgl.app/library/github_light.svg" width="20" height="20" alt=""></picture> **Git, GitHub, GitHub Actions y GHCR** | Control de versiones, automatización de pruebas y publicación de imágenes. |

#### Desarrollo y pruebas

| Tecnología | Uso en el proyecto |
| --- | --- |
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://svgl.app/library/pnpm_dark.svg"><img src="https://svgl.app/library/pnpm.svg" width="20" height="20" alt=""></picture> **pnpm, dotenv y tsx** | Dependencias, variables de entorno y ejecución de TypeScript en desarrollo. |
| <img src="https://svgl.app/library/vitest.svg" width="20" height="20" alt=""> **Vitest y `node:test`** | Pruebas automatizadas del backend y de utilidades del frontend. |
| **TypeScript y svelte-check** | Chequeos de tipos en la API y en los componentes Svelte. |
| **Biome, Prettier y Prettier Plugin Svelte** | Formato y análisis estático del código. |

Logos de tecnologías por [SVGL](https://svgl.app/).

### Cómo se integran

```mermaid
flowchart LR
    Navegador --> Web["Vercel · SvelteKit"]
    Web -->|"SSR y /api"| Worker["Cloudflare Workers · Hono"]
    Worker -->|"Prisma y Hyperdrive"| Datos["Supabase · PostgreSQL"]
    Worker --> Archivos["Supabase Storage"]
```

**Frontend, API y datos.** SvelteKit usa `API_URL` tanto para renderizar las páginas en Vercel como para dirigir las peticiones del navegador al Worker. Hono valida cada operación y sus repositorios consultan PostgreSQL mediante Prisma e Hyperdrive. La API también controla el acceso a imágenes y documentos guardados en Supabase Storage.

**Cuentas, correo y seguridad.** El navegador conserva un identificador de sesión en una cookie HttpOnly. El servidor verifica el registro de sesión y puede revocarlo. Para los formularios protegidos, Turnstile entrega un token que la API valida con Siteverify. Los POST de autenticación llevan la IP firmada por el proxy y el Worker aplica límites por IP y cuenta. Google permite iniciar sesión y Nodemailer usa Gmail para la verificación del registro y la recuperación de contraseña.

**Mapas, direcciones y radios.** Mapbox dibuja el mapa con los lugares y eventos del catálogo. Nominatim puede sugerir una dirección a partir del punto elegido en un formulario. Radio Browser aporta el catálogo de emisoras y el reproductor reproduce el audio de sus streams.

**SEO y analítica.** Las páginas públicas sirven por SSR los títulos, las descripciones y las vistas previas para compartir. El sitemap y los datos estructurados facilitan el descubrimiento del contenido. Cloudflare Web Analytics reúne métricas básicas de navegación.

**Docker y entrega.** En localhost, HAProxy cumple el papel del proxy y la API usa PostgreSQL directamente. Compose construye las imágenes, genera un certificado interno y ejecuta las migraciones al iniciar. GitHub Actions comprueba la aplicación y el arranque tanto en HTTP local como en HTTPS.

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
