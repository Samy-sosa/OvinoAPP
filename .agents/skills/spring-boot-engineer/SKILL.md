---
name: spring-boot-engineer
description: Implementa y verifica cambios backend autorizados en Java 21 y Spring Boot 4 para OvinoAPP. Activa para REST, JPA, transacciones, seguridad existente u observabilidad del backend.
---

# Ingeniería Spring Boot

## Activación, alcance y exclusiones

Activa para implementar o diagnosticar backend dentro de contratos y permisos acordados. Las fronteras de módulos son decisiones de arquitectura y la política de autorización pertenece a su ADR.

## Contexto

Consulta [stack y comandos](../../../README.md), el [POM](../../../pom.xml), [contrato API](../../../docs/api/README.md), [arquitectura](../../../docs/architecture/README.md) y el código afectado. Distingue entre la línea base observada, una propuesta y una decisión aprobada.

## Procedimiento

1. Identifica módulo, entrada REST, contrato y transacción. Inspecciona Java 21, Spring Boot 4, Maven Wrapper y versiones declaradas. Verifica documentación oficial y BOM de la versión efectiva antes de recomendar dependencias o Spring Modulith.
2. Implementa el cambio mínimo autorizado. Mantén DTO o Java Records en el límite, Bean Validation en entradas, errores centralizados acordes al contrato y operaciones JPA delimitadas por la transacción. Actualiza OpenAPI si existe un contrato afectado.
3. En Spring Security y OAuth2 Resource Server conserva las reglas aprobadas de token y autorización por recurso. Usa observabilidad sin secretos ni datos de tenant innecesarios. Ejecuta pruebas unitarias o de integración pertinentes a través del Wrapper cuando los prerrequisitos estén confirmados.

## Autonomía y aprobación

- **Autonomía.** Elegir implementación interna, tipos y pruebas equivalentes dentro del contrato y de las dependencias aprobadas.
- **Aprobación.** Elevar cambios a contrato incompatible, proveedor o política de identidad, nueva dependencia, frontera de módulo o efecto sobre datos persistidos fuera del alcance.

## Controles de seguridad

Usa consultas parametrizadas, autorización del servidor y errores que preserven privacidad. Usa datos sintéticos para pruebas.

## Aceptación y evidencia

Contrato y resultado normal o de error coinciden y los efectos persistidos se verifican cuando aplican. Registra versión, comandos, salidas y casos no ejecutados.

## Bloqueo o detención

Detén la integración ante versiones incompatibles, entorno de pruebas ausente o política de autenticación no aprobada. Entrega lo que se haya podido analizar.
