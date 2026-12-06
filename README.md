# Localito

**PWA SaaS para la gestión integral de almacenes, minimarkets y comercios de barrio.**

Localito es una aplicación web para que el almacén de barrio venda y controle su stock, su caja y sus fiados desde el celular, con apoyo de inteligencia artificial. Es el Proyecto APT del Capstone de Ingeniería en Informática de Duoc UC, sede Plaza Norte (2026).

| | |
| --- | --- |
| Aplicación en producción | https://localito-saas.vercel.app |
| Código fuente | [CamiloGonzalezSt/LocalitoSaaS](https://github.com/CamiloGonzalezSt/LocalitoSaaS) |
| Evidencias académicas | Este repositorio, organizado por fase |
| Gestión del proyecto | Trello, espacio de trabajo «Localito SaaS» (un tablero por sprint) |
| Docente | Álvaro Andrés Mellado Pimentel |

## Integrantes y roles

| Integrante | Rol | Responsabilidades |
| --- | --- | --- |
| Camilo González | Developer | Diseño de la interfaz y la experiencia de usuario; desarrollo del frontend y del backend; modelo de datos, integración de IA y despliegue. |
| Alexander Patiño | Product Owner | Definición de requisitos e historias de usuario con criterios de aceptación; priorización del Product Backlog; revisión de cada incremento en la Sprint Review. |
| Samuel Solís | Scrum Master | Realización y utilidad de cada evento Scrum; gestión del tablero y seguimiento del avance; remoción de impedimentos y cuidado de los tiempos. |

Los roles de Product Owner y Scrum Master fueron rotativos cada dos sprints. La tabla muestra la asignación de la presentación final.

## Descripción

**Qué hace.** Integra en una sola aplicación el punto de venta, el inventario con kardex, los clientes y el fiado, la caja por turno, las compras a proveedores, los reportes y la auditoría. Funciona sin conexión para vender y sincroniza al volver la señal. Incluye Venta Rápida, que arma el ticket desde una foto del mesón, e ingreso de mercadería desde la foto de una factura; en ambos casos la IA propone y la persona confirma.

**A quién va dirigido.** A almacenes, minimarkets, botillerías y comercios de barrio administrados por sus dueños, donde una misma persona vende, compra, cobra fiados y cuadra la caja.

**Qué problema resuelve.** El almacén lleva ventas, stock, caja y fiado en un cuaderno y a ojo: pierde dinero, pierde deudas y digita todo dos veces. En Chile existen más de 146 mil almacenes de barrio, que generan cerca de 420 mil empleos (Sercotec, citado por Emol, 2026), y el 81 % lleva el inventario y las ventas con lápiz y papel (Mediabanco, 2024).

| Dolor del almacén | Respuesta de Localito |
| --- | --- |
| El fiado se anota en un cuaderno y se pierden deudas | Fiado digital por cliente: cupo, saldo, abonos y recordatorio por WhatsApp |
| Stock y caja se llevan a ojo | Cada venta descuenta stock y la caja se cuadra por turno |
| Todo se digita dos veces | Registro único: foto con IA, código de barras o búsqueda |

El análisis de innovación y valor agregado está en [Innovación y valor agregado](Fase%203/Evidencias%20Grupales/Innovacion_y_Valor_Agregado_Localito.docx).

## Metodología de trabajo

El equipo trabajó con **Scrum**: una semana de preparación y ocho sprints de dos semanas, con Sprint Planning, Daily Scrum, refinamiento, Sprint Review y Sprint Retrospective en cada iteración. El seguimiento se realizó en Trello, con un tablero por sprint y uno para el Product Backlog. Una historia pasa a «Hecho» solo cuando cumple la [Definition of Done](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Definition%20of%20Done.docx).

| Sprint | Período | Historias de usuario | Estado |
| --- | --- | --- | --- |
| Preparación | 10 – 14 ago | Definición inicial y organización técnica | Cerrado |
| Sprint 1 | 17 – 28 ago | HU-01 a 03 · Login, roles y datos aislados por negocio | Cerrado |
| Sprint 2 | 31 ago – 11 sep | HU-04 a 08 · Negocio, usuarios, catálogo y stock inicial | Cerrado |
| Sprint 3 | 14 – 25 sep | HU-09 a 12 · Kardex, alertas y código de barras (offline pasa al S4) | Cerrado |
| Sprint 4 | 28 sep – 9 oct | HU-13 a 18 · POS, descuentos, pagos divididos, caja y offline | Cerrado |
| Sprint 5 | 12 – 23 oct | HU-19 a 25 · Clientes, fiado, devoluciones, auditoría y proveedores | Cerrado |
| Sprint 6 | 26 oct – 6 nov | HU-26 · Órdenes de compra | Cerrado |
| Sprint 7 | 9 – 20 nov | HU-27 a 30 · Recepción de mercadería, CSV y dashboard | Cerrado |
| Sprint 8 | 23 nov – 4 dic | HU-31 a 33 · Reportes e IA visual; cobro de planes, validación integral y versión final | En curso, cierre el 4 dic |

El detalle está en [Metodología Scrum](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Metodologia%20Scrum.docx), [Product Backlog](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Product%20Backlog.docx), [Sprint Backlog](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Sprint%20Backlog.docx) y [Retrospectivas](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Retrospectivas.docx).

## Arquitectura de la solución

Localito sigue una arquitectura cliente-servidor de tres capas, organizada como monorepo en TypeScript.

```mermaid
flowchart TD
    U[Dueño o vendedor en el celular] --> W[PWA React + TypeScript<br/>cola offline, IndexedDB, lector ZXing]
    W -- HTTPS / REST --> A[API Node.js + Express<br/>autenticación, roles, reglas de negocio]
    A --> D[(PostgreSQL 16<br/>Supabase)]
    A -. análisis de imagen .-> I[Groq · modelo de visión]
    A -. recuperación de contraseña .-> M[Gmail o Resend]
    A -. pago de planes, modo de prueba .-> P[Webpay Plus · Mercado Pago]
    V[Vercel: frontend estático y API serverless] --- W
    V --- A
```

- La lógica crítica y los permisos se validan siempre en la API; el frontend nunca recibe claves de proveedores.
- Cada negocio opera aislado: el negocio activo se obtiene de la sesión en el servidor.
- Cada venta lleva una clave de idempotencia, por lo que un reintento o una sincronización offline no la duplica.
- La IA solo propone; la venta, el stock y las recepciones los confirma una persona.

Diagramas y decisiones de diseño: [Arquitectura](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Arquitectura.docx), [Diagramas UML](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Diagramas%20UML.docx), [Modelo de datos](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Modelo%20de%20datos.docx) y [Requisitos no funcionales](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Requisitos%20no%20funcionales.docx).

## Tecnologías utilizadas

| Capa | Tecnologías |
| --- | --- |
| Frontend | React 18, TypeScript, Vite, PWA (Service Worker, IndexedDB), ZXing |
| Backend | Node.js 20, Express 4, TypeScript |
| Base de datos | PostgreSQL 16 (Supabase en producción) |
| Inteligencia artificial | Groq, modelo de visión `qwen/qwen3.8-27b` |
| Pagos de planes | Webpay Plus (Transbank) y Mercado Pago, en modo de prueba |
| Nube y despliegue | Vercel; Docker y Docker Compose para ejecución local |
| Calidad | Pruebas con el ejecutor nativo de Node.js, Cypress y GitHub Actions |

## Cómo ejecutar el proyecto localmente

### Con Docker (recomendado)

Requiere Docker Desktop con Docker Compose 2.17 o superior. Durante la construcción se descarga el código del repositorio LocalitoSaaS.

```bash
git clone https://github.com/CamiloGonzalezSt/Capstone_Localito.git
cd Capstone_Localito
docker compose up --build
```

- Aplicación web: http://localhost:5173
- Estado de la API: http://localhost:3000/health
- Para detener: `docker compose down`

Al iniciar, la API crea el esquema en PostgreSQL y carga negocios de demostración. Las cuentas de demostración están definidas en el archivo `.env.example` del repositorio de código. Para activar la IA, el correo o los pagos de prueba, copia [`.env.example`](.env.example) como `.env` y completa las claves.

### Sin Docker

Requiere Node.js 20 o superior y PostgreSQL 16 (o Docker solo para la base de datos).

```bash
git clone https://github.com/CamiloGonzalezSt/LocalitoSaaS.git
cd LocalitoSaaS
npm install
cp .env.example .env
npm run db:up
npm run dev:api
```

En otra terminal, `npm run dev:web` y luego abrir http://localhost:5173. El comando `npm run check` ejecuta la verificación de tipos, las pruebas y la compilación.

El [Manual técnico](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Manual%20Tecnico.docx) y el documento [Docker](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Docker.docx) explican la instalación, las variables de entorno y el despliegue.

## Pruebas y resultados

| Prueba | Resultado |
| --- | --- |
| Automatizadas de lógica y diseño | 78 / 78 aprobadas |
| Integración en PostgreSQL 16 | 15 / 15 aprobadas |
| Casos HTTP de la API | 12 / 12 aprobados |
| Carga: 10 usuarios, 1.000 productos | 6.220 ventas, 0 errores, 0 stock negativo, p95 máximo de 696 ms |
| Respaldo y restauración | Estructura idéntica tras restaurar |
| Uso con comerciantes reales | Pendiente (piloto posterior) |

Los registros de ejecución están en [Evidencias Pruebas](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Evidencias%20Pruebas) (ver su [LEEME](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Evidencias%20Pruebas/LEEME.md)). El [Plan de pruebas](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Plan%20de%20Pruebas.docx) incluye el catálogo de casos y el resumen de pruebas por sprint, y la [Matriz de trazabilidad](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Matriz%20de%20Trazabilidad.docx) relaciona requisitos, historias y pruebas.

## Estructura del repositorio

```text
Capstone_Localito/
├── Fase 1/                     Definición del proyecto APT (20 %)
│   ├── Evidencias Grupales/    Formativa, guía de definición, presentación y planilla
│   └── Evidencias Individuales/ Autoevaluaciones y diarios de reflexión
├── Fase 2/                     Desarrollo del proyecto APT (50 %)
│   ├── Evidencias Grupales/    Guías de avance e informe final, sumativa y planilla
│   ├── Evidencias Individuales/ Diarios de reflexión
│   └── Evidencias Proyecto/    Evidencias del proyecto APT
│       ├── Evidencias de documentación/ Artefactos Scrum, diseño, manuales y evaluación económica
│       │   └── Evidencias Pruebas/      Registros de ejecución de pruebas, carga y restauración
│       └── Evidencias de sistema/       Aplicación (código fuente y capturas) y Base de Datos (schema.sql)
├── Fase 3/                     Presentación del proyecto APT (30 %)
│   ├── Evidencias Grupales/    Presentación final, guía, innovación y planilla
│   └── Evidencias Individuales/ Diarios de reflexión
├── docker-compose.yml          PostgreSQL, API y frontend
├── Dockerfile                  Imagen de la API
├── Dockerfile.web              Imagen del frontend con Nginx
├── nginx.conf                  Configuración del servidor web
└── .env.example                Variables opcionales
```

## Documentos principales

| Documento | Ubicación |
| --- | --- |
| Informe final del proyecto | [2.7 Sumativa Final Fase 2](Fase%202/Evidencias%20Grupales/2.7_APT122_Sumativa%20Final%20Fase2.docx) |
| Documento de inicio de proyecto | [Documento de inicio](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Documento%20de%20inicio%20de%20proyecto.docx) |
| Product Vision | [Product Vision](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Product%20Vision.docx) |
| Especificación de requisitos | [SRS](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/SRS%20especificaci%C3%B3n%20de%20requisitos.docx) |
| Informe académico | [Informe académico](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Informe%20Academico.docx) |
| Evaluación económica (VAN, TIR, payback) | [Evaluación económica](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Evaluacion_Economica_Localito.docx) y [modelo en Excel](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Modelo_Evaluacion_Economica_Localito.xlsx) |
| Costo de IA | [Costo de IA en Venta Rápida](Fase%202/Evidencias%20Proyecto/Evidencias%20de%20documentaci%C3%B3n/Costo_IA_Venta_Rapida.docx) |
| Presentación final | [Presentación final del proyecto](Fase%203/Evidencias%20Grupales/Presentaci%C3%B3n%20Final%20del%20proyecto%20%28Espa%C3%B1ol%29.pptx) |

## Estado y próximos pasos

Al 1 de diciembre de 2026, 30 de las 33 historias están cerradas y las tres restantes (reportes e IA visual) están en revisión dentro del Sprint 8, que cierra el 4 de diciembre. Los próximos pasos son la boleta electrónica del SII y un piloto con almacenes reales (corto plazo), IA para reconocer clientes y múltiples sucursales (mediano plazo), y e-commerce, fidelización y analítica (largo plazo).

## Referencias

- Emol. (2026, 2 de noviembre). *Encuentro anual de Socios Alvi convoca a miles de comerciantes para impulsar los negocios de barrio.* https://www.emol.com/noticias/Tendencias/2026/10/29/1215577/encuentro-socios-alvi-2026.html
- Mediabanco. (2024, 11 de octubre). *Estudio revela que el 81% de los almacenes sigue llevando el inventario y control de ventas con lápiz y papel.* https://www.mediabanco.com/estudio-revela-que-el-81-de-los-almacenes-sigue-llevando-el-inventario-y-control-de-ventas-con-lapiz-y-papel/
