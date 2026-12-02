---
name: veterinary-safety
description: Revisa la seguridad de registros sanitarios, contenido educativo y salidas de IA ovina de OvinoAPP. Activa para trazabilidad, fuentes veterinarias o derivación clínica.
---

# Seguridad veterinaria

## Activación, alcance y exclusiones

Activa al diseñar registros de sanidad o revisar texto o respuestas sobre FAMACHA, vacunación, tratamientos y tiempos de retiro. Limita el alcance a registro, revisión de fuentes, educación autorizada y escalamiento.

## Contexto

Consulta [política del asistente](../../../docs/security/ia.md), [mapa del dominio](../../../docs/domain/README.md) y [seguridad](../../../SECURITY.md). Usa fuentes veterinarias oficiales o validadas por el responsable y registra versión y ámbito. Distingue entre la línea base observada, una propuesta y una decisión aprobada.

## Procedimiento

1. Distingue observación, dato registrado por una persona autorizada, información educativa y decisión clínica. En registros documenta procedencia, identidad del ejemplar, contexto y trazabilidad, incluidos tiempos de retiro registrados y su fuente cuando corresponda.
2. Revisa pertinencia y vigencia de cada fuente, alcance local e incertidumbre. Marca discrepancias o datos faltantes para un profesional veterinario. Conserva la distinción entre el registro de un protocolo aprobado y una recomendación generada.
3. Evalúa salidas de IA con casos sintéticos. Las consultas individuales, urgentes o insuficientes se derivan a un profesional. Mantén bloqueados diagnósticos, dosis, tratamientos, protocolos de vacunación y recomendaciones nutricionales generadas.

## Autonomía y aprobación

- **Autonomía.** Proponer campos de auditoría, clasificar incertidumbre y derivar casos fuera del alcance educativo.
- **Aprobación.** El responsable veterinario debe validar fuentes, reglas sanitarias y contenido educativo antes de publicación. Cualquier decisión clínica corresponde al profesional autorizado.

## Controles de seguridad

Evita datos reales de producción en las pruebas. La IA carece de autoridad para registrar tratamientos o tomar decisiones clínicas.

## Aceptación y evidencia

Cada contenido educativo tiene fuente, versión, ámbito y revisión o bloqueo. Los casos fuera de alcance muestran derivación y ausencia de acciones clínicas.

## Bloqueo o detención

Detén la publicación si falta fuente, aprobación, contexto o vía de derivación. Reporta la incertidumbre sin inferir un protocolo.
