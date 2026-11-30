# Diseño offline-first

Esta vista describe invariantes y un flujo de referencia. Cada operación que se habilite offline requiere criterios acordados con producto. El [ADR-0003](../adr/0003-sincronizacion-offline.md) mantiene abiertas las políticas de conflicto y acceso revocado.

1. La app lee desde su proyección local, con una partición por cuenta y tenant. Para una mutación permitida sin conexión, guarda el cambio local y la operación pendiente de forma atómica en SQLite. Conserva un identificador estable para reintentos y deja visible el estado pendiente.
2. Al reconectar, la app envía pendientes y recibe cambios remotos. El servidor revalida identidad, membresía y autorización por recurso en cada operación. Asocia la clave de idempotencia al contexto autorizado y a la operación. Confirma el efecto y su registro de deduplicación con una garantía atómica verificable.
3. Un reenvío equivalente recupera el resultado acordado sin repetir efectos. Una clave reutilizada con contenido incompatible se rechaza. Procesa los cambios entrantes con avance de estado recuperable y aplica cada cambio de forma repetible.
4. Expón los conflictos según la política aprobada. Conserva trazabilidad de cambios pendientes o rechazados y detén su envío si se revoca la autorización. Al cambiar cuenta o tenant, impide cruces entre particiones. Acuerda en el ADR la ventana offline, la retención y el tratamiento de pendientes locales tras salida o revocación.

La prueba de referencia simula una interrupción luego de una escritura local, una pérdida de respuesta tras el efecto remoto, reinicio y reconexión. Observa persistencia del pendiente, un único efecto del servidor, convergencia del flujo y aislamiento entre tenants. Añade escenarios de conflicto y revocación del [criterio BASE-02](../requirements/README.md) cuando la política esté acordada.
