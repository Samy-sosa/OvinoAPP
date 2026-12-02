---
name: software-architect
description: Diseña y evalúa límites de módulos, contratos API y eventos, dependencias y ADR de OvinoAPP. Activa para decisiones de arquitectura o verificación estructural del monolito modular.
---

# Arquitectura de software

## Activación, alcance y exclusiones

Activa ante un límite de módulo, contrato transversal, dependencia, decisión de escalabilidad o ADR. El alcance es el diseño y su comprobación estructural. Para cambios locales de implementación con límites definidos, usa la skill de la tecnología afectada.

## Contexto

Consulta [arquitectura](../../../docs/architecture/README.md), [API](../../../docs/api/README.md) y [ADR](../../../docs/adr/README.md). Contrasta la versión adoptada antes de aplicar la [verificación oficial de Spring Modulith](https://docs.spring.io/spring-modulith/reference/verification.html). Distingue entre la línea base observada, una propuesta y una decisión aprobada.

## Procedimiento

1. Traza capacidades, propietarios de datos, invariantes y dependencias observadas. Usa DDD pragmático para separar responsabilidades. Aplica SOLID en cada límite, KISS y YAGNI a la estructura y DRY a decisiones y reglas compartidas.
2. Define contratos públicos, semántica de errores, compatibilidad y dependencias permitidas. Compara llamadas síncronas y eventos por acoplamiento, transacción, garantía de entrega y coste operativo. Usa eventos cuando el caso justifique esas garantías.
3. Compara al menos las opciones viables del caso, registra compromisos de escalabilidad y mantenibilidad en un ADR y especifica cómo verificar ciclos y acceso a internals. Ejecuta la comprobación existente de Spring Modulith si es aplicable y está disponible.

## Autonomía y aprobación

- **Autonomía.** Proponer módulos, interfaces y comprobaciones a partir de límites aprobados, y elegir la opción más simple para un diseño reversible.
- **Aprobación.** Elevar cambios de frontera de confianza, extracción de servicios, contratos incompatibles o cambios de propiedad con efecto sobre datos existentes.

## Controles de seguridad

Mantén propiedad de escritura y autorización en el límite que controla el recurso. Refleja tenant y propósito en flujos intermodulares sin exponer datos de más.

## Aceptación y evidencia

Cada módulo afectado tiene dueño, API y dependencias explícitas. La evidencia muestra el grafo o el resultado de la verificación estructural, las opciones del ADR y un criterio por riesgo relevante.

## Bloqueo o detención

Detén la aprobación del diseño si existe un ciclo, titularidad ambigua, incompatibilidad de versiones o una decisión crítica sin aprobar. Entrega el diagnóstico independiente disponible.
