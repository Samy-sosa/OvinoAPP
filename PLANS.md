# Planificación y cierre

## Preparar un incremento

1. Inspecciona el estado de Git y las instrucciones aplicables. Describe el resultado esperado, el cambio autorizado, las exclusiones y los artefactos afectados.
2. Vincula los [requisitos y criterios](docs/requirements/README.md) y divide el trabajo en incrementos verificables. Por incremento, registra dependencias, evidencia esperada y el control que la obtendrá.
3. Identifica impactos en datos existentes, clientes desplegados, límites de confianza y sincronización. Define compatibilidad, orden de despliegue y recuperación cuando apliquen. Envía decisiones críticas a [aprobación humana](SECURITY.md).
4. Ejecuta el [flujo de revisión](harness/code_review/README.md). En el [registro de fase](harness/context/README.md) deja el estado y la siguiente acción. En el [historial](harness/build-log.md) registra lo observado por criterio y control.

## Fase 00 · Engineering Harness

| Incremento | Entregable | Criterios |
| --- | --- | --- |
| Inventario | Estado inicial y requisitos de la fase | F00-02 |
| Diseño documental | Políticas, alcance de producto, arquitectura, ADR y guías especializadas | F00-01, F00-03, F00-04 |
| Cierre | Revisión del conjunto, alcance Git, evidencias y pendientes | F00-05, F00-06 |

## Fase 00.1 · Estabilización y revisión

La edición autorizada se limita a las ocho rutas documentales y de exclusión acordadas. La revisión del contenido del README y la decisión sobre el índice y el merge se gestionan por separado.

| Criterio | Condición de salida |
| --- | --- |
| F001-01 | El README conserva la documentación de OvinoAPP, carece de marcadores y deja el antecedente entrante en la bitácora. |
| F001-02 | El plan y el roadmap coinciden en alcance, numeración y dependencias. Los criterios F00 y BASE, los requisitos técnicos y la evidencia previa siguen disponibles. |
| F001-03 | La guía de compilación queda visible para Git. Los artefactos de compilación representativos siguen ignorados. |
| F001-04 | Los enlaces locales resuelven, el diff de contenido se limita al alcance autorizado y los hashes protegidos, el índice y las referencias del merge coinciden con la captura previa a la edición. |
| F001-05 | El responsable confirma el historial entrante y autoriza por separado el tratamiento del índice y el cierre del merge. |

## Fase 01 · Skills, subagentes y herramientas MCP

La [secuencia del roadmap](ROADMAP.md) requiere el cierre de fase 00.1 y autorización del nuevo alcance. La propuesta de fase 01 consiste en:

- Definir el catálogo de roles y skills, con entregable, permisos, límites de delegación y criterios de revisión por rol.
- Evaluar herramientas MCP por necesidad, permisos y acceso a datos. Las configuraciones y habilitaciones se someten al alcance aprobado.
- Validar el flujo en un caso reproducible de solo lectura, con comandos, resultados esperados y evidencia de que el árbol y el índice conservan su estado.

### Fase 01.4 · Validación funcional

| ID | Condición de salida |
| --- | --- |
| F014-01 | `architect`, `security_engineer` y `qa_reviewer` se ejecutan con sus perfiles personalizados y devuelven un informe por rol. El principal contrasta los 14 manifiestos de skills y los seis perfiles con el catálogo de la sesión. |
| F014-02 | La prueba se ejecuta en un sandbox de solo lectura y compara `HEAD`, índice y huellas de los archivos visibles para Git antes y después. |
| F014-03 | IntelliJ devuelve metadatos de OvinoAPP con una herramienta de inspección. Context7 permanece desactivado en la configuración y fuera del catálogo efectivo. |

### Fase 02.1 · DevSecOps y línea base reproducible

| ID | Condición de salida |
| --- | --- |
| F021-01 | Git carece de entradas sin resolver. Se registra la evidencia de 01.4 y el estado de F001-05 sin atribuir aprobaciones históricas por inferencia. |
| F021-02 | Codex 0.172.0 admite la lista explícita de IntelliJ. En una sesión recargada, el catálogo coincide con la lista, la conexión responde y Context7 permanece desactivado. Se comprueba Brave Mode en el IDE. |
| F021-03 | Se registra el estado y la versión de Java 21, Maven Wrapper, Docker, Compose y Flutter. El Wrapper verifica la distribución oficial. Compose y Testcontainers fijan la misma imagen MySQL 8.4 y Compose publica solo en loopback con credenciales locales excluidas de Git. |
| F021-04 | Se documentan las versiones y la decisión sobre Modulith, Flyway, Security y Actuator. Se ejecuta `mvnw.cmd verify` con Surefire, Failsafe y JaCoCo, o se registra el bloqueo y hasta dónde llegó la ejecución. |
| F021-05 | Los workflows de compilación, pruebas y análisis fijan versiones y acciones. Se revisan permisos, entradas de PR, uso de secretos, salidas y condiciones de bloqueo. Se registra por separado cualquier resultado real de escaneo. |
| F021-06 | Se revisa el modelo de amenazas de desarrollo y entrega. QA y seguridad auditan el diff. El cierre documenta hallazgos, pruebas, riesgos residuales y controles pendientes. |

## Fases 02 a 05 · Preparación técnica y primer flujo

| Fase | Evidencia de salida |
| --- | --- |
| 02 · Arquitectura, modelo de amenazas y línea base reproducible | Registrar versiones ejecutadas, disponibilidad de Docker y Compose, caché o acceso de red requerido y resultados de compilación, pruebas y arranque con MySQL de prueba. Revisar el modelo de amenazas, comprobar compatibilidad Spring Boot–Spring Modulith con fuentes oficiales y una prueba autorizada, definir el monorepositorio Flutter y acordar la línea mínima de CI y sus controles. |
| 03 · Identidad, autenticación y multi-tenancy | Validar con producto la relación organización–tenant–rancho y obtener decisión sobre identidad, membresía y autorización en [ADR-0002](docs/adr/0002-identidad-y-tenancy.md). Demostrar acceso permitido, denegación cruzada y ausencia de efectos con BASE-01. |
| 04 · Ranchos, persistencia e inventario | Acordar el primer flujo acotado, su contrato y datos mínimos. Verificar integridad, compatibilidad de migraciones y recuperación según la [guía de datos](docs/database/README.md). |
| 05 · Flutter y sincronización offline-first | Seleccionar con producto un flujo offline y acordar revocación, conflictos y repetición en [ADR-0003](docs/adr/0003-sincronizacion-offline.md). Demostrar BASE-02 mediante las comprobaciones del [diseño offline](docs/architecture/offline-first.md). |

Las fases 06–13 siguen el [roadmap](ROADMAP.md) y reciben un plan específico antes de su autorización. Los [requisitos y criterios transversales](docs/requirements/README.md) y los [controles de revisión](harness/code_review/README.md) siguen vigentes.

## Deuda técnica inicial

La fase indica cuándo se espera producir evidencia o aprobar la decisión. La [bitácora de 02.1](harness/build-log.md#fase-021--devsecops-y-línea-base-reproducible) registra los avances de la línea base.

| ID | Fase | Trabajo y estado | Evidencia de cierre |
| --- | --- | --- | --- |
| DT-01 | 02 | Imagen MySQL 8.4.13.1 LTS fijada por digest en Compose y Testcontainers. Arranque de MySQL e integración verificados con Testcontainers. | Misma versión acordada, arranque y pruebas de integración observados. |
| DT-02 | 02 | Docker Engine 29.8.0 y Compose 5.5.1 confirmados fuera del sandbox. Pendiente probar la publicación de puerto del MySQL de desarrollo. | Versiones ejecutadas y acceso a infraestructura de prueba confirmado. |
| DT-03 | 02 | Maven Wrapper 3.10.2 verificado con Java 21 en Windows, incluida instalación limpia con checksum. | Versión efectiva y prerrequisitos reproducibles registrados en la bitácora de 02.1. |
| DT-04 | 02 | Compilación y pruebas del backend verificadas con `mvnw.cmd verify`. | Comandos, entorno y resultados registrados en la bitácora de 02.1. |
| DT-05 | 02 | Compatibilidad documental de Spring Modulith 2.0.10 con Spring Boot 4.0.10 registrada. Comprobación funcional pendiente. | Fuentes oficiales y comprobación reproducible. |
| DT-06 | 02 | Definir la estructura del monorepositorio con Flutter. | Rutas, límites y comandos de verificación documentados. |
| DT-07 | 02 | Validar el modelo de amenazas. | Flujos, controles, responsables y evidencias revisados. |
| DT-08 | 03 y 05 | Aprobar los ADR de identidad y multi-tenancy y de sincronización. | Aprobaciones humanas de [ADR-0002](docs/adr/0002-identidad-y-tenancy.md) y [ADR-0003](docs/adr/0003-sincronizacion-offline.md) registradas antes de aplicar las decisiones. |
