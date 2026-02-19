# ============================================
# DOCKERFILE - BACKEND (Bun + Express)
# ============================================
# Este archivo define cómo construir la imagen
# del backend para Docker
# ============================================

# ==========================================
# ETAPA: Base
# ==========================================
# Usamos la imagen oficial de Bun
FROM oven/bun:1 as base

# Establecer directorio de trabajo
WORKDIR /app

# Copiar archivos de dependencias primero
# (aprovecha el cache de Docker)
COPY package.json bun.lockb ./

# ==========================================
# ETAPA: Dependencias de Producción
# ==========================================
FROM base AS install

# Instalar SOLO dependencias de producción
RUN bun install --frozen-lockfile --production

# ==========================================
# ETAPA: Desarrollo
# ==========================================
FROM base AS development

# Instalar TODAS las dependencias (incluye dev)
RUN bun install --frozen-lockfile

# Copiar todo el código fuente
COPY . .

# Exponer puerto
EXPOSE 5000

# Comando de desarrollo (con hot reload)
CMD ["bun", "run", "dev"]

# ==========================================
# ETAPA: Build
# ==========================================
FROM base AS build

# Instalar dependencias
RUN bun install --frozen-lockfile

# Copiar código fuente
COPY . .

# Compilar TypeScript (si es necesario)
RUN bun run build

# ==========================================
# ETAPA: Producción
# ==========================================
FROM base AS production

# Copiar solo dependencias de producción
COPY --from=install /app/node_modules ./node_modules

# Copiar archivos compilados (o código fuente)
COPY --from=build /app/dist ./dist
COPY --from=build /app/src ./src
COPY --from=build /app/package.json ./

# Variables de entorno por defecto
ENV NODE_ENV=production
ENV PORT=5000

# Exponer puerto
EXPOSE 5000

# Usuario no-root para seguridad
USER bun

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD bun run healthcheck || exit 1

# Comando de producción
CMD ["bun", "run", "start"]

# ============================================
# CÓMO USAR ESTE DOCKERFILE
# ============================================
#
# Desarrollo:
#   docker build --target development -t crm-backend:dev .
#   docker run -p 5000:5000 crm-backend:dev
#
# Producción:
#   docker build --target production -t crm-backend:prod .
#   docker run -p 5000:5000 crm-backend:prod
#
# Con docker-compose (usa "development" por defecto):
#   docker-compose up backend
#
# ============================================
