---
name: ai-engineer
description: Diseña y evalúa integraciones de IA de OvinoAPP con OpenAI API. Activa para RAG, prompts, salidas estructuradas, herramientas autorizadas, privacidad o evaluación de respuestas.
---

# Ingeniería de IA

## Activación, alcance y exclusiones

Activa para diseñar una integración, actualizar un prompt de producto o evaluar un modelo y su salida. Los criterios clínicos se rigen por veterinary-safety y las decisiones de tenant por multi-tenant-security.

## Contexto

Consulta [política del asistente](../../../docs/security/ia.md), [modelo de amenazas](../../../docs/security/modelo-de-amenazas.md) y [seguridad](../../../SECURITY.md). Consulta documentación oficial de API para el modelo y capacidades utilizados. Distingue entre la línea base observada, una propuesta y una decisión aprobada.

## Procedimiento

1. Define caso de uso, límites, contrato de entrada y Structured Outputs aplicables. Versiona prompts, separa instrucciones de contenido recuperado y limita RAG al propósito y tenant autorizados por el servidor.
2. Valida esquema, salida y operaciones fuera del modelo. Deniega por defecto herramientas sin permisos explícitos y exige controles independientes para acciones y acceso. Prueba con entradas sintéticas directas e indirectas sin exponer secretos ni ejecutar acciones de riesgo.
3. Define límites de tokens, costes y rate limiting con el presupuesto acordado. Mide calidad, errores, latencia y gasto con datos minimizados. Versiona conjunto, modelo y resultados. Usa mocks para evaluación local y casos de rechazo o derivación veterinaria.

## Autonomía y aprobación

- **Autonomía.** Diseñar prompts, esquemas y evaluaciones locales con datos sintéticos dentro del caso aprobado.
- **Aprobación.** Elevar nuevos proveedores, modelos o herramientas con cambio de riesgo, transferencia de datos, ampliación de privilegios, presupuesto o publicación del asistente.

## Controles de seguridad

Las claves de API quedan fuera de código, prompts y versionados. Aplica minimización, aislamiento por tenant y evidencia redactada. El modelo carece de autoridad para ejecutar decisiones clínicas.

## Aceptación y evidencia

Registra versiones, esquema, pasos de evaluación y resultados observados. Los casos de contenido no confiable y referencias entre tenants prueban denegación de accesos y acciones no autorizadas. Las consultas clínicas muestran derivación.

## Bloqueo o detención

Detén llamadas reales o herramientas activas si faltan aprobación, política de datos, presupuesto o custodia de claves. Usa evaluación local cuando sea viable.
