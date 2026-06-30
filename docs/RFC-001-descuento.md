# RFC-001: Campo `discount_percent` en productos

## Descripción

Agregar `discount_percent` (0 a 100) a los productos.

## Motivo

El campo es requerido por contabilidad para registrar promociones y descuentos.

## Impacto

- Base de datos: nueva columna y restricción de rango.
- API: entrada y salida de productos.
- Validación: solamente se permiten valores entre 0 y 100.
- Pruebas: casos válidos e inválidos mediante HTTP.

## Criterios de aceptación

- `POST /products` acepta `discount_percent`.
- Si el campo no se envía, su valor predeterminado es `0`.
- `GET /products` devuelve `discount_percent`.
- Un valor fuera del rango de 0 a 100 produce una respuesta HTTP 422.

## Verificación

1. Ejecutar `db/schema.sql` y `db/migrations/001_add_discount.sql`.
2. Crear un producto con descuento de 10 mediante Swagger o curl.
3. Intentar crear un producto con descuento de 150 y comprobar el error 422.

