# Contexto de trabajo

Al retomar una tarea, compara Git y las instrucciones aplicables con el último registro. Lee sólo los requisitos, ADR y rutas afectados. Registra objetivo, alcance, estado, criterio, evidencia, responsable de bloqueos y siguiente acción. Mantén los resultados de controles en la [bitácora](../build-log.md) y enlaza las fuentes canónicas.

## Registro de fase 00

**Objetivo.** Crear el entorno documental y la metodología. Alcance y criterios en [PLANS](../../PLANS.md) y [requisitos](../../docs/requirements/README.md). El registro de evidencia está en la [bitácora](../build-log.md).

| Tema abierto | Observación o supuesto | Siguiente acción o responsable por confirmar |
| --- | --- | --- |
| Visibilidad de la guía de compilación | Una regla existente en la configuración de Git excluye el directorio solicitado. La guía existe en disco y los comandos canónicos están en el README raíz. | Responsable del repositorio. Decidir si se autoriza una excepción estrecha en una fase posterior. |
| Disponibilidad del entorno | Docker y Compose no se localizaron en el PATH de la sesión. La presencia de un cliente MySQL local no demuestra la disponibilidad del servidor o del objetivo 8.4. | Ingeniería. Validar entorno, wrapper, versiones de imágenes y pruebas en la fase 01 propuesta. |
| Arquitectura e identidad | El monolito modular es un requisito. Spring Modulith, la relación entre organización y tenant, la fuente de membresía y la política offline siguen por decidir. | Arquitectura, seguridad y producto. Revisar el [registro ADR](../../docs/adr/README.md). |
| Responsables y fuentes | Quedan por confirmar titulares de aprobación, canal de seguridad, responsables de datos y criterio veterinario, fuentes de precios y fuentes o protocolos veterinarios aprobados. | Producto y seguridad. Validar antes de especificar los flujos afectados. |
| Integraciones externas | FCM y OpenAI están previstos. Alcance de datos y revisión de privacidad siguen abiertos. | Seguridad y responsable de datos. Evaluar antes de integrar. |

**Siguiente acción propuesta.** Solicitar autorización para el [plan de fase 01](../../PLANS.md) y mantener abiertas las decisiones de arquitectura y operación hasta obtener evidencia y aprobación.
