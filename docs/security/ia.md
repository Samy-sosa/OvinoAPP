# Seguridad y límites del asistente de IA

Integración futura. Antes de habilitarla, el responsable de producto, seguridad y la persona responsable del criterio veterinario deben acordar los usos permitidos, las fuentes aprobadas, los límites de la salida y el mecanismo de derivación. La transferencia de datos a OpenAI requiere evaluación y aprobación del límite de confianza según [SECURITY](../../SECURITY.md).

## Controles de diseño

- Trata indicaciones de usuarios y contenido recuperado, adjuntos, páginas y resultados de herramientas como datos no confiables. Separa políticas del sistema, datos del usuario y contenido recuperado. Aplica autorización y alcance del tenant en el servidor antes de recuperar cualquier dato.
- Usa mínimo privilegio y capacidades explícitamente autorizadas. Para cada operación sensible valida identidad, recurso, entrada y alcance fuera del modelo y exige aprobación humana cuando corresponda. Separa el material de un tenant de otros, minimiza los datos enviados y excluye secretos, credenciales e instrucciones internas de las respuestas.
- Valida estructura y contenido de salida antes de mostrarlo o usarlo. Limita permisos y alcances aunque el modelo siga instrucciones maliciosas. Prueba escenarios sintéticos de inyección directa e indirecta con resultados observables. [OWASP LLM01:2025](https://genai.owasp.org/llmrisk/llm01-prompt-injection/)

## Información veterinaria

- Limita la respuesta a información educativa dentro del alcance aprobado y con fuentes autorizadas. Expresa incertidumbre y deriva consultas clínicas, urgentes o con datos insuficientes a un profesional veterinario.
- Bloquea diagnósticos individuales, prescripciones, dosificaciones, planes de tratamiento y recomendaciones clínicas autónomas. La salida del asistente no debe activar tratamientos, modificar registros clínicos ni tomar decisiones veterinarias.
- Verifica antes de habilitar la función que los casos fuera de alcance se derivan, las fuentes no se inventan y ninguna salida ejecuta acciones clínicas. Registra responsable de revisión, evidencia y restricciones aplicadas.
