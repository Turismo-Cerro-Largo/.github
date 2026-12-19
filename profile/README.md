<div align="center">
  <a href="https://cerrolargo360.vercel.app/">
    <img src="https://raw.githubusercontent.com/Turismo-Cerro-Largo/frontend/0ef5471a55d74b6c48723d4df3b16e17c511caed/static/SEO/logo-seo-1080.png" width="195" height="195" alt="Logo de Cerro Largo 360">
  </a>
  <h1>Cerro Largo 360</h1>
  <p><strong>Una guía turística para recorrer Cerro Largo, Uruguay.</strong></p>
  <p>
    <a href="https://cerrolargo360.vercel.app/">Visitar el portal</a> ·
    <a href="https://cerrolargo360.vercel.app/mapa">Explorar el mapa</a> ·
    <a href="#equipo">Conocer al equipo</a> ·
    <a href="https://github.com/Turismo-Cerro-Largo/.github#arranque-local">Ejecutar en local</a>
  </p>
</div>

## El proyecto

Cerro Largo 360 es un portal turístico para visitantes y residentes. Nació para reunir la información que suele estar repartida entre varios sitios al planificar una visita al departamento.

## La solución

En el portal podés explorar lugares y localidades en un mapa, consultar la agenda y los horarios de ómnibus, y escuchar radios locales. Los organizadores proponen eventos desde su panel y el equipo administrador los revisa antes de publicarlos.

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

| Capa | Tecnologías |
| --- | --- |
| [**Frontend**](https://github.com/Turismo-Cerro-Largo/frontend) | <img src="https://svgl.app/library/svelte.svg" width="20" height="20" alt=""> SvelteKit, TypeScript, Tailwind CSS y Mapbox |
| [**Backend**](https://github.com/Turismo-Cerro-Largo/backend) | <img src="https://svgl.app/library/hono.svg" width="20" height="20" alt=""> API REST en Hono, TypeScript y Prisma |
| **Datos y archivos** | <img src="https://svgl.app/library/supabase.svg" width="20" height="20" alt=""> PostgreSQL y Supabase Storage |
| **Alojamiento** | <img src="https://svgl.app/library/cloudflare.svg" width="20" height="20" alt=""> Vercel y Cloudflare Workers |
| [**Entorno local**](https://github.com/Turismo-Cerro-Largo/.github#arranque-local) | <img src="https://svgl.app/library/docker.svg" width="20" height="20" alt=""> Docker Compose, Node.js y HAProxy |

### Cómo se integran

Vercel sirve el portal de SvelteKit y reenvía las solicitudes de la API al Worker de Cloudflare. La API consulta PostgreSQL mediante Prisma e Hyperdrive y controla la lectura de archivos en Supabase Storage. En localhost, Docker Compose levanta los servicios y HAProxy dirige las peticiones.

Mapbox muestra los destinos y eventos, Nominatim ayuda a completar direcciones y Radio Browser aporta las emisoras. Turnstile protege los formularios, Google OAuth permite iniciar sesión y Gmail entrega los correos de verificación y recuperación.

[Lista completa de tecnologías](https://github.com/Turismo-Cerro-Largo/.github#tecnologías) · [Detalle de las integraciones](https://github.com/Turismo-Cerro-Largo/.github#cómo-se-integran) · [Logos por SVGL](https://svgl.app/)
