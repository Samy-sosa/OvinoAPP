# Arquitectura de OvinoAPP

## Estado observado

El backend se encuentra en el arranque de Spring Boot. Los componentes declarados y las herramientas observadas están inventariados en [README](../../README.md). La fase 00 describe un diseño objetivo.

## Contexto y límites propuestos

~~~text
Usuario → app Flutter → API Spring Boot → módulos de dominio → MySQL
              ↕                      ↑
        SQLite / Drift         identidad / membresía verificada

Backend → FCM u OpenAI sólo tras aprobar el límite de confianza aplicable
~~~

El dispositivo retiene sólo los datos locales que el flujo y su política autorizan. La API valida la identidad y aplica la política de tenant y recurso. La base de datos y los servicios externos tienen límites propios de acceso. Proveedor de identidad, protocolos y transferencia de datos quedan pendientes de decisión. Consulta [seguridad](../../SECURITY.md) y [modelado de amenazas](../security/modelo-de-amenazas.md).

## Monolito modular

Un despliegue backend reúne módulos con responsabilidades de negocio y propiedad explícita de sus datos. El [mapa del dominio](../domain/README.md) sirve para acordar fronteras antes de definir paquetes. Para cada módulo acordado, documenta propósito, agregados o datos que posee, contrato público, eventos publicados o consumidos y dependencias permitidas. Accede a otros módulos mediante su contrato. Conserva las escrituras dentro del módulo propietario y comprueba la ausencia de ciclos. La adjudicación de responsabilidades compartidas se documenta en ADR.

La adopción de Spring Modulith depende de confirmar compatibilidad con el POM y poder ejecutar la verificación de fronteras con la versión seleccionada. El [ADR-0001](../adr/0001-monolito-modular.md) registra esa condición.

## Vistas de detalle

- [Offline-first y sincronización](offline-first.md).
- [Datos y migraciones](../database/README.md).
- [Contrato de API](../api/README.md).
- [Identidad y tenancy](../adr/0002-identidad-y-tenancy.md).
