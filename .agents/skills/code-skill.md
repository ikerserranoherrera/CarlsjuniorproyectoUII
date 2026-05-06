# 💻 Skill de Código - Carl's Jr.

Estándares técnicos para el catálogo de productos.

## Arquitectura

- **Models**: `ProductoModel` (nombre, descripcion, precio, categoria, imagen, disponible, stock, fecha_creacion).
- **Services**: `FirestoreService` para la colección `productos`.
- **Utils**: Formateadores de fecha para el campo `fecha_creacion`.

## Operaciones CRUD

- ✅ **CREATE**: Registro de nuevos lanzamientos o promociones temporales.
- ✅ **READ**: Listado por categorías (Thickburgers, Chicken, Sides, Shakes).
- ✅ **UPDATE**: Modificación rápida de disponibilidad (switch booleano) y stock.
- ✅ **DELETE**: Eliminación de productos fuera de temporada.

## Reglas de Implementación

- El campo `disponible` debe ser un `bool`.
- El campo `fecha_creacion` debe generarse automáticamente al guardar (Timestamp).
- El campo `precio` debe permitir cálculos de IVA.
