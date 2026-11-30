# ADR-0003 · Sincronización, conflictos y revocación

**Estado.** Propuesto. Requiere revisión y aprobación humana.

**Contexto.** El encargo requiere trabajo sin conexión y sincronización bidireccional idempotente. Una operación puede repetirse después de perder su confirmación, y la autoridad del usuario puede cambiar mientras el dispositivo está offline.

**Opciones.** Comparar rechazo de versiones obsoletas con resolución asistida frente a combinación automática cuando el dominio permita conservar invariantes. Comparar mantener pendientes revocados bajo acceso restringido para resolución autorizada frente a eliminarlos según política de privacidad. Evalúa pérdida, exposición y capacidad de recuperación.

**Invariantes y decisión pendiente.** Conservar identificador estable, reautorizar en el servidor y garantizar un solo efecto por operación equivalente. Acordar primer flujo offline, ventana de operación, resolución por clase de cambio, retención o purga al revocar/cerrar sesión y recuperación tras fallos. Registra evidencia y aprobación antes de adoptar una política con riesgo de pérdida.

**Verificación pendiente.** Demostrar BASE-02 más aislamiento entre cuentas y tenants. Observar el estado local y remoto tras reinicio, repetición, pérdida de respuesta, conflicto y revocación. Véanse [diseño offline](../architecture/offline-first.md) y [criterios](../requirements/README.md).
