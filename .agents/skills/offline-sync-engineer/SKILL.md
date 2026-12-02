---
name: offline-sync-engineer
description: Diseña y verifica el protocolo offline-first de OvinoAPP entre SQLite y Drift y el servidor. Activa para outbox, idempotencia, sincronización incremental, conflictos, revocación o recuperación.
---

# Sincronización offline-first

## Activación, alcance y exclusiones

Activa cuando una operación admita escritura offline, replay o reconciliación. Cubre el contrato y la verificación extremo a extremo. Los widgets se gestionan con flutter-engineer.

## Contexto

Consulta [offline-first](../../../docs/architecture/offline-first.md), [ADR de sincronización](../../../docs/adr/0003-sincronizacion-offline.md), [criterios BASE](../../../docs/requirements/README.md) y [modelo de amenazas](../../../docs/security/modelo-de-amenazas.md). Distingue entre la línea base observada, una propuesta y una decisión aprobada.

## Procedimiento

1. Define identificador UUID estable, versión del registro y cursor incremental según contrato. Guarda en una transacción SQLite/Drift la mutación permitida y la outbox persistente por cuenta y tenant.
2. Coordina push y pull bidireccionales. Reautoriza en servidor, vincula clave idempotente a contexto y operación, confirma efecto y deduplicación de forma atómica. Define tratamiento de repeticiones, operaciones desordenadas y eliminaciones sin resucitar registros.
3. Aplica la política de conflictos aprobada. Clasifica errores transitorios para reintentos con backoff acotado, y errores permanentes o revocados para detener envíos. Recupera tras reinicio y verifica convergencia. Trata la ejecución en segundo plano de Android e iOS como capacidad a comprobar, con recuperación en primer plano.

## Autonomía y aprobación

- **Autonomía.** Diseñar escenarios de recuperación y seleccionar estrategias reversibles de programación dentro del protocolo aprobado.
- **Aprobación.** Escalar política de conflicto, eliminación, retención, ventana offline, purga y revocación antes de cualquier decisión que pueda causar pérdida o exposición.

## Controles de seguridad

Protege datos locales, separa particiones y detén operaciones revocadas. Valida autorización del servidor aun en reenvíos.

## Aceptación y evidencia

Demuestra o deja pendiente cada caso aplicable de duplicado, desconexión, respuesta perdida, reinicio, conflicto, eliminación y cambio de cuenta o tenant. Registra efectos local y remoto, incluido único efecto por operación válida.

## Bloqueo o detención

Detén cambios de protocolo si falta política de conflictos, revocación o contrato del servidor. Puedes documentar casos y dependencias.
