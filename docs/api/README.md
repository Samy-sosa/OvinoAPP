# Diseño del contrato de API

La fase 00 no define rutas, códigos de respuesta concretos ni un esquema público. Documenta cada operación antes de implementarla y acuerda la compatibilidad con la app.

| Aspecto | Qué especificar |
| --- | --- |
| Propósito y datos | ID del requisito, módulo propietario, acción, recurso, campos mínimos, validación, límites y errores observables. |
| Identidad y autorización | Emisor y audiencia autorizados cuando se decidan, membresía y permisos por recurso. Aplica también permisos por propiedad y operación de lote cuando corresponda. |
| Sincronización | Contrato de reintento, idempotencia, criterio de equivalencia, orden o cursor si aplica y resultado de conflicto o revocación. |
| Compatibilidad y operación | Versiones de cliente soportadas, manejo de consumo de recursos, trazabilidad redactada y compatibilidad de cambios. |

La evidencia incluye un caso autorizado, una denegación de acceso cruzado sin filtración ni modificación y los errores y reintentos correspondientes al contrato. Usa [requisitos y criterios](../requirements/README.md), [seguridad](../../SECURITY.md) y [sincronización offline](../architecture/offline-first.md) como puntos de partida.
