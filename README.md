# Backend - Sistema CRM

Backend construido con **Bun + Express + TypeScript + MongoDB**

## Arquitectura

Arquitectura Hexagonal (Ports & Adapters):
- **Core**: Lógica de negocio pura
- **Infrastructure**: Implementaciones técnicas
- **Shared**: Código compartido

## Inicio Rápido

```bash
# Instalar dependencias
bun install

# Configurar variables de entorno
cp .env.example .env

# Iniciar en desarrollo
bun run dev
```

## Endpoints Principales

- `POST /api/auth/register` - Registro de usuario
- `POST /api/auth/login` - Login
- `GET /api/auth/me` - Usuario actual
- `GET /api/customers` - Listar clientes
- `POST /api/customers` - Crear cliente

Ver documentación completa en Swagger: http://localhost:5000/api-docs
