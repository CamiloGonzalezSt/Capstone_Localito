# Evidencias de pruebas — Localito

Ejecución del 04-10-2026 sobre PostgreSQL 16 real. Origen: repositorio LocalitoSaaS, rama `mejoras/verificacion-postgres`, carpeta `evidencias/verificacion_postgres`.

| Resultado (presentación final) | Archivo | Valor registrado |
|---|---|---|
| 78 pruebas automatizadas | `test_final.log` | 93 pruebas: 78 aprobadas, 0 fallidas (las 15 de PostgreSQL se omiten sin base de datos) |
| 15 pruebas de integración con PostgreSQL | `pg_final.log` | 15 de 15 aprobadas (CP-114 a CP-117, CP-119, fiado, caja, compras, suscripción, integridad) |
| Prueba de carga | `carga_cp123.log`, `carga_cp123.json` | 10 usuarios concurrentes, 1.000 productos, 6.220 ventas, 0 errores, p95 máximo 696 ms, inventario consistente |
| Respaldo y restauración (CP-118) | `restauracion_cp118/resumen.txt` | Estructura idéntica, respaldo 0,11 s, restauración 0,18 s |
| Pruebas HTTP sobre la API | `api_resultados_postgres.json`, `smoke_postgres.json` | Resultados por endpoint |
| Compilación y tipos | `build.log`, `typecheck.log` | Sin errores |

El archivo de respaldo de la base de datos (`respaldo.dump`) no se incluye en este paquete.
