# MigracionDB - MiSistemaVentas

Práctica de gestión de configuración: Git, FastAPI y una migración de PostgreSQL.

## Requisitos

- Python 3.10 o superior
- Docker Desktop
- DBeaver Community (para ejecutar y capturar los scripts SQL)

## Base de datos

```powershell
docker compose up -d postgres
```

Conexión para DBeaver y la API:

- Host: `localhost`
- Puerto: `5433`
- Base: `fran_db`
- Usuario: `postgres`
- Contraseña: `postgres123`

Ejecuta primero `db/schema.sql` y después `db/migrations/001_add_discount.sql`.

## API

```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
uvicorn app.main:app --reload
```

Swagger estará disponible en <http://127.0.0.1:8000/docs>.

