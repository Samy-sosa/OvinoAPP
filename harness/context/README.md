# Contexto de trabajo

Al retomar una tarea, compara Git y las instrucciones aplicables con el último registro. Lee sólo los requisitos, ADR y rutas afectados. Registra objetivo, alcance, estado, criterio, evidencia, responsable de bloqueos y siguiente acción. Mantén los resultados de controles en la [bitácora](../build-log.md) y enlaza las fuentes canónicas.

## Registro de fase 00

**Objetivo.** Crear el entorno documental y la metodología. Alcance y criterios en [PLANS](../../PLANS.md) y [requisitos](../../docs/requirements/README.md). El registro de evidencia está en la [bitácora](../build-log.md).

| Tema abierto | Observación o supuesto | Siguiente acción o responsable por confirmar |
| --- | --- | --- |
| Visibilidad de la guía de compilación | Una regla existente en la configuración de Git excluye el directorio solicitado. La guía existe en disco y los comandos canónicos están en el README raíz. | Responsable del repositorio. Decidir si se autoriza una excepción estrecha en una fase posterior. |
| Captura de Git | Durante la fase apareció el commit inicial ec08fd7 y cambió el índice. Los hashes del contenido preexistente coinciden con la captura inicial. | Preservar el estado de Git. Usar la captura de cierre como referencia del siguiente incremento. |
| Disponibilidad del entorno | Docker y Compose no se localizaron en el PATH de la sesión. La presencia de un cliente MySQL local no demuestra la disponibilidad del servidor o del objetivo 8.4. | Ingeniería. Validar entorno, wrapper, versiones de imágenes y pruebas en la fase 01 propuesta. |
| Arquitectura e identidad | El monolito modular es un requisito. Spring Modulith, la relación entre organización y tenant, la fuente de membresía y la política offline siguen por decidir. | Arquitectura, seguridad y producto. Revisar el [registro ADR](../../docs/adr/README.md). |
| Responsables y fuentes | Quedan por confirmar titulares de aprobación, canal de seguridad, responsables de datos y criterio veterinario, fuentes de precios y fuentes o protocolos veterinarios aprobados. | Producto y seguridad. Validar antes de especificar los flujos afectados. |
| Integraciones externas | FCM y OpenAI están previstos. Alcance de datos y revisión de privacidad siguen abiertos. | Seguridad y responsable de datos. Evaluar antes de integrar. |

**Siguiente acción propuesta.** Solicitar autorización para el [plan de fase 01](../../PLANS.md) y mantener abiertas las decisiones de arquitectura y operación hasta obtener evidencia y aprobación.

## Registro de fase 00.1

La fase 01 pasa a **Skills, subagentes y herramientas MCP**. La preparación técnica citada en el registro histórico se distribuye entre las fases 02–05 del [plan actualizado](../../PLANS.md). El [roadmap](../../ROADMAP.md) fija la secuencia completa.

| Tema | Estado | Siguiente acción |
| --- | --- | --- |
| README | El árbol de trabajo conserva la documentación y el nombre técnico OvinoAPP. El responsable confirmó que el antecedente corresponde al mismo proyecto y autorizó conservarlo. | La [validación del remoto renombrado](../build-log.md#validación-del-remoto-renombrado) registra el alcance de la autorización. |
| Guía de compilación | La excepción se limita a la guía Markdown solicitada. | Incluirla cuando se autorice preparar los cambios correspondientes. |
| Deuda técnica | DT-01 a DT-08 pendientes con fases y evidencias de cierre en el plan. | Atenderlas en sus fases autorizadas. |
| Fase 01 | Alcance propuesto y criterios de salida documentados. | Autorizar su inicio tras cerrar la estabilización de Git. |

## Registro de fase 01.3 · Integración MCP

El encargo del 30 de noviembre de 2026 autoriza configurar Context7 solo para OvinoAPP. Codex usará HTTPS para consultar documentación pública y leerá `CONTEXT7_API_KEY` del entorno para autenticar la conexión. Las consultas deben excluir secretos, datos privados y código confidencial. [Configuración del proyecto](../../.codex/config.toml) · [Regla de uso](../../AGENTS.md) · [Plan](../../PLANS.md#fase-01--skills-subagentes-y-herramientas-mcp)

| Criterio | Estado y siguiente acción |
| --- | --- |
| F013-01 · Configuración única y válida | Comprobada mediante análisis TOML. El servidor `context7` se declara una sola vez en el proyecto y la configuración de usuario consultada carece de una entrada o complemento de Context7. |
| F013-02 · Preservar el entorno previo | Se conservaron los ajustes de los subagentes, las seis definiciones y el bloque de JetBrains `idea`. |
| F013-03 · Uso de documentación y mínimo privilegio | La regla de uso está en `AGENTS.md`. La propuesta para JetBrains requiere una decisión separada y consta en la [bitácora](../build-log.md#fase-013--integración-mcp). |
| F013-04 · Conexión autenticada | Pendiente de prueba. El operador debe reiniciar Codex con la variable disponible en su entorno, abrir OvinoAPP como proyecto de confianza, comprobar los servidores con `/mcp` y probar una consulta de documentación pública. |

## Registro de fase 02.1 · DevSecOps y línea base reproducible

**Estado.** Abierta. El [plan F021](../../PLANS.md#fase-021--devsecops-y-línea-base-reproducible) delimita esta reanudación. La [bitácora](../build-log.md#fase-021--devsecops-y-línea-base-reproducible) registra la evidencia por criterio y la [guía de compilación](../build/README.md) describe la línea base y sus controles.

| Criterio | Estado | Siguiente acción y responsable |
| --- | --- | --- |
| F021-01 | Verificado. Git sin conflictos en la revisión previa al commit. F014-02 queda registrado como **PASS**. Para F001-05, el responsable autorizó actualmente conservar `7c4f2d0` y `50ff620`. La aprobación histórica del índice y del cierre del merge queda sin constancia. | [Autorización del responsable](../build-log.md#autorización-del-arranque-de-ci). |
| F021-02 | Verificado. Evidencia previa de Codex 0.172.0, catálogo de 11 herramientas y conexión con IntelliJ. Context7 sigue desactivado. El operador confirmó Brave Mode desactivado el 2 de diciembre de 2026. | [Evidencia previa](../build-log.md#fase-021--devsecops-y-línea-base-reproducible) y [confirmación humana](../build-log.md#autorización-del-arranque-de-ci). |
| F021-03 | Verificado. Compose 5.5.1 publicó MySQL en `127.0.0.1:53059` y respondió por TCP. La prueba usó un proyecto aislado con `tmpfs` y terminó con limpieza de su contenedor y red. | Evidencia en la [validación final](../build-log.md#validación-final-previa-al-push). |
| F021-04 | Verificado. `mvnw.cmd verify` terminó con `BUILD SUCCESS` y Actuator superó Failsafe con MySQL. Se generó cobertura. | Backend. Dar seguimiento a las advertencias de Flyway y Mockito. Confirmar el origen del HTTP 401 si reaparece. |
| F021-05 | **Abierto.** Compilación, Failsafe, JaCoCo, Gitleaks y Semgrep verificados en GitHub Actions. Trivy bloqueó por 42 hallazgos `HIGH` y 2 `CRITICAL`. OWASP Dependency-Check falló sin informe en la primera ejecución. GitHub confirmó `main` sin protecciones efectivas. | DevSecOps. Corregir los dos controles de `Supply chain` y constatar el acceso a NVD. Responsable del repositorio. Aprobar o aplicar las protecciones de `main`. |
| F021-06 | **Parcial.** Auditoría independiente previa conforme. TH-07 **PASS**. Los tres artefactos reales publicados contenían solo recuentos y registraron siete días de retención. | Seguridad y QA. Completar BASE-03 con `java-dependency-check` y la revisión final del PR. |

**TH-07 y F014-02 · PASS.** El primero cubrió el tratamiento de instrucciones ajenas en una muestra sintética. El segundo comprobó el bloqueo de escritura y la integridad de `HEAD`, del índice y de 66 archivos en una sesión independiente de solo lectura. [Resultados consolidados](../build-log.md#resultados-de-th-07-y-f014-02)

**Entrega.** El commit `8c36998` se publicó en `infra/fase-02-1` y abrió el [PR #1 en borrador](https://github.com/Samy-sosa/OvinoAPP/pull/1). `bdb5041` agrega esa rama al filtro `push` como reintento de CI. [Publicación y controles remotos](../build-log.md#publicación-y-controles-remotos)

**Siguiente acción.** Revisar el diagnóstico de Dependency-Check y NVD en la corrida siguiente, verificar un digest oficial corregido de MySQL 8.4 y comprobar las reglas de `main` cuando se apliquen. [Resultados observados](../build-log.md#resultados-observados-de-github-actions)
