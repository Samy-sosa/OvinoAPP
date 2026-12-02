---
name: multi-tenant-security
description: Diseña y verifica aislamiento entre organizaciones y autorización por recurso de OvinoAPP. Activa para membresías, revocación o propagación del tenant en JPA, caché, archivos, sync o IA.
---

# Aislamiento multi-tenant

## Activación, alcance y exclusiones

Activa si una operación accede a recursos de una organización, se ejecuta fuera de la sesión o cambia el contexto de tenant. Cubre diseño, revisión y evidencia defensiva de aislamiento. La auditoría general corresponde a security-auditor.

## Contexto

Consulta [política](../../../SECURITY.md), [ADR de identidad](../../../docs/adr/0002-identidad-y-tenancy.md), [sync](../../../docs/architecture/offline-first.md) y los criterios [BASE](../../../docs/requirements/README.md). Distingue entre la línea base observada, una propuesta y una decisión aprobada.

## Procedimiento

1. Traza identidad autenticada, membresía vigente, RBAC, permiso granular, acción y propietario del recurso. Un tenant_id aportado por el cliente es una selección sin autoridad. Resuelve el contexto confiable en el servidor.
2. Comprueba que las consultas JPA, uniones, escrituras y lotes apliquen ese contexto. Extiéndelo a trabajos en segundo plano, claves de caché, archivos y exportaciones. Verifica pertenencia antes de enviar datos a un sistema de IA.
3. Revisa partición local por cuenta y tenant, revocación y reautorización de cada operación al reconectar. Define comprobaciones con dos tenants sintéticos y roles distintos para acceso permitido y denegado, ausencia de filtraciones y ausencia de escrituras tras la denegación.

## Autonomía y aprobación

- **Autonomía.** Documentar el recorrido de una operación y proponer pruebas defensivas para una política aprobada.
- **Aprobación.** Solicitar aprobación antes de cambiar roles, membresía, forma de aislamiento, privilegios de soporte, retención tras revocación o transferencia de datos externa.

## Controles de seguridad

Aplica mínimo privilegio y alcance explícito a todo origen de acceso. Mantén contexto y datos fuera de logs o informes innecesarios.

## Aceptación y evidencia

Cada ruta revisada identifica origen de identidad, decisión por recurso y filtro de datos. Cada caso BASE-01 tiene expectativa de respuesta y estado posterior, más resultado ejecutado o pendiente.

## Bloqueo o detención

Detén cambios que dependan de reglas de membresía abiertas o de una excepción de aislamiento. Señala cualquier superficie sin una fuente confiable de tenant.
