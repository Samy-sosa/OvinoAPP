---
name: mysql-engineer
description: Diseña y verifica esquemas, consultas, índices y migraciones Flyway de OvinoAPP en MySQL 8.4 LTS. Activa para integridad, concurrencia, rendimiento o recuperación de datos.
---

# Ingeniería MySQL

## Activación, alcance y exclusiones

Activa cuando cambien el modelo físico, Flyway, bloqueo transaccional, rendimiento SQL o evidencia de recuperación. Los cambios de política de tenancy requieren ADR.

## Contexto

Consulta [datos](../../../docs/database/README.md), [ADR de identidad](../../../docs/adr/0002-identidad-y-tenancy.md), [stack](../../../README.md) y [manual oficial MySQL 8.4](https://dev.mysql.com/doc/refman/8.4/en/). Distingue entre la línea base observada, una propuesta y una decisión aprobada.

## Procedimiento

1. Modela entidades, normalización y restricciones de integridad según invariantes y tenant. Revisa claves foráneas, filtros y unicidad compuesta conforme al alcance aprobado.
2. Con datos sintéticos, compara planes con EXPLAIN para las formas representativas de consulta. Justifica índices compuestos por predicados, orden y coste de escritura. Revisa concurrencia, aislamiento de transacción y orden de bloqueos.
3. Planifica Flyway para instalación limpia y actualización desde un esquema soportado. Conserva migraciones aplicadas y define transición compatible, respaldo y prueba de restauración cuando correspondan.

## Autonomía y aprobación

- **Autonomía.** Proponer índices, esquemas y formas de consulta compatibles y realizar comprobaciones locales autorizadas en una base desechable.
- **Aprobación.** Requieren aprobación migraciones destructivas, cambios de aislamiento o acceso operativo, y acciones de respaldo o restauración fuera del entorno desechable.

## Controles de seguridad

Usa cuentas de mínimo privilegio y consultas parametrizadas. Las bases de producción quedan excluidas de pruebas. Asegura integridad entre tenants.

## Aceptación y evidencia

Hay esquema o diff, integridad comprobada y resultados de migración limpia y actualización cuando apliquen. Registra versión, planes y evidencia de recuperación o sus bloqueos.

## Bloqueo o detención

Detente ante destino no confirmado, riesgo de pérdida sin recuperación demostrable o falta de aprobación para una migración crítica.
