# ---- API de Localito (Node 20 + Express + TypeScript) ----
# El código fuente se obtiene del repositorio LocalitoSaaS mediante el contexto
# de construcción "codigo", definido en docker-compose.yml.
FROM node:20-alpine AS build
WORKDIR /app

# Dependencias (aprovecha la caché de capas)
COPY --from=codigo package.json package-lock.json .npmrc ./
COPY --from=codigo packages/shared/package.json packages/shared/
COPY --from=codigo apps/api/package.json apps/api/
COPY --from=codigo apps/web/package.json apps/web/
RUN npm ci --no-audit --no-fund

# Código, esquema de base de datos y compilación
COPY --from=codigo packages/shared packages/shared
COPY --from=codigo apps/api apps/api
COPY --from=codigo db db
RUN npm run build -w packages/shared && npm run build -w apps/api

# ---- Imagen final ----
FROM node:20-alpine
WORKDIR /app
ENV NODE_ENV=production
COPY --from=build /app /app

EXPOSE 3000
CMD ["npm", "run", "start", "-w", "apps/api"]
