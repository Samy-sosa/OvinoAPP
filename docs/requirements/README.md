# Requisitos y aceptación

El encargo de fase 00 es la fuente del alcance documental y de las capacidades previstas. El [mapa del dominio](../domain/README.md) registra estas últimas. Las reglas, prioridades y métricas de producto se validan con su responsable antes de pasar a un plan de implementación.

## Criterios de fase 00

| ID | Resultado observable | Comprobación y evidencia esperada |
| --- | --- | --- |
| F00-01 | Desde la raíz están presentes los siete documentos de entrada, una guía en cada uno de los diez directorios pedidos y la bitácora. | Inventario de rutas, existencias en disco y visibilidad en Git, con cualquier ruta ignorada identificada. |
| F00-02 | Está separado lo observado en el entorno, lo declarado en el checkout y lo propuesto. | Contrastar la matriz de [README](../../README.md) con comandos de versión, manifiesto, configuración y árbol del repositorio. |
| F00-03 | Están descritos el monolito modular, la propiedad de datos, tenant y recurso, offline-first, idempotencia, privacidad, amenazas, controles OWASP y límites de IA. | Inspección de arquitectura, seguridad y ADR. Verificar que las decisiones abiertas tengan estado y condición de cierre. |
| F00-04 | Hay un flujo de trabajo con criterios medibles, pruebas, revisión, aprobación y resultados por control. | Inspección de [PLANS](../../PLANS.md), [revisión](../../harness/code_review/README.md) y bitácora. |
| F00-05 | Al comparar con el estado inicial, sólo aparecen documentos autorizados. Los archivos existentes, la skill y el índice mantienen su contenido previo. | Git antes y después, hashes y comprobación de cambios fuera de alcance. |
| F00-06 | Las referencias locales nuevas resuelven y la evidencia registra resultados, bloqueos y próximos pasos. | Validar enlaces, comprobar Markdown nuevo y revisar el [registro de fase](../../harness/context/README.md). |

## Registrar un requisito futuro

Usa un ID estable y registra fuente, estado, actor, tenant y rol cuando apliquen, disparador, resultado, invariantes, alcance, preguntas y enlace al ADR pertinente. Para cada criterio, define estado inicial, acción, resultado observable, método de verificación y evidencia esperada. Incluye casos de rechazo y reconexión según el flujo. Distingue requisitos confirmados de hipótesis y propuestas.

### Criterios transversales para futuros incrementos

| ID | Condición verificable cuando aplica |
| --- | --- |
| BASE-01 | Con dos tenants y roles distintos, una acción autorizada produce el efecto esperado. Una petición sobre el recurso del otro tenant produce la denegación acordada, sin datos expuestos ni cambios persistidos. |
| BASE-02 | Tras perder la conexión, reiniciar y reconectar, el flujo seleccionado conserva las operaciones permitidas. Reenviar una operación ya confirmada produce un único efecto y un resultado estable. Una operación revocada se rechaza sin cambios remotos. |
| BASE-03 | En la superficie modificada, la inspección y pruebas aplicables muestran que secretos y datos sensibles quedan fuera de registros, respuestas, artefactos y transferencias carentes de autorización. |
| BASE-04 | Si se incorpora IA, las pruebas con contenido no confiable no conceden permisos ni producen filtraciones o acciones fuera del alcance. Los casos veterinarios fuera de los límites aprobados se derivan según la [política de IA](../security/ia.md). |
