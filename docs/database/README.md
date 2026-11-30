# Datos y migraciones

## Persistencia de referencia

MySQL 8.4 LTS es el objetivo para el servidor. El estado real de Compose y Testcontainers se captura en el [inventario](../../README.md). SQLite y Drift están previstos para la proyección local y la cola de operaciones de la app. La elección de estrategia física de tenancy y las decisiones de claves, identificadores y retención están abiertas.

Los datos de negocio pertenecen a su módulo y, donde corresponda, a su tenant. Antes de aprobar un esquema, registra propietario, claves, alcance de tenant en lecturas y escrituras, relaciones y restricciones de integridad relevantes. Verifica que las referencias entre recursos no permitan vincular tenants distintos. Registra finalidad, datos mínimos, retención y eliminación en servidor, dispositivo y respaldos conforme a [SECURITY](../../SECURITY.md).

## Preparar un cambio

1. Describe los datos existentes y la compatibilidad de lectura y escritura durante el despliegue. Define cómo detectar pérdida y qué recuperación se puede verificar antes de aprobar un cambio destructivo.
2. En Flyway usa el historial versionado del servidor. Mantén inalteradas las migraciones ya aplicadas a entornos compartidos y expresa las correcciones con una migración posterior. En Drift prueba cambios de esquema con pendientes de sincronización preservados.
3. Verifica instalación limpia y actualización desde una versión de esquema soportada con datos sintéticos representativos. Observa invariantes, aislamiento entre dos tenants y recuperación acordada. Registra versión real del motor y resultado en la [bitácora](../../harness/build-log.md).

El inventario de fase 00 deja pendientes las migraciones Flyway y el esquema móvil.
