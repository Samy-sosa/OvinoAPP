# Bitácora de verificaciones

Registra por incremento la revisión o snapshot, comando o inspección, criterio, resultado esperado, observación y enlace a evidencia. Usa resultados redactados y enlaza el [plan](../PLANS.md) y el [contexto](context/README.md).

## Fase 00 · Preparación documental

**Referencia.** Árbol de trabajo comparado con la captura inicial de Git, índice y hashes de archivos preexistentes. Evidencia de inspección del POM, wrapper, Compose, configuración de pruebas, árbol y versiones locales en [README](../README.md).

| Criterio | Resultado y evidencia |
| --- | --- |
| F00-01 | Verificado en disco. Hay 23 Markdown en las rutas autorizadas y los diez directorios solicitados. Git ve 22 documentos. La regla de compilación de la línea 28 de la configuración de exclusiones omite la guía local de compilación. La guía operativa canónica queda en el README raíz. |
| F00-02 | Verificado. Se contrastaron las versiones locales observadas, manifiesto, wrapper, Compose y prueba de contexto con la matriz de stack. MySQL figura como cliente local 8.0.31 y objetivo de servidor 8.4 LTS. |
| F00-03 | Verificado por inspección. Arquitectura y seguridad documentan módulos, datos, tenancy, offline y controles. Los ADR distinguen el estilo establecido de las decisiones aún pendientes. |
| F00-04 | Verificado por inspección. El plan vincula incrementos y criterios. La guía de revisión define comprobaciones, condiciones de aprobación y evidencia. Las operaciones críticas requieren aprobación humana. |
| F00-05 | Alcance de contenido verificado. Los SHA-256 de los 16 archivos preexistentes coinciden con la captura inicial, incluida la skill. Las 23 rutas nuevas son Markdown autorizados. El índice ya no coincide con la captura inicial. Durante la fase apareció el commit inicial ec08fd7. Se preservó ese estado de Git. |
| F00-06 | Verificado. Se comprobaron los enlaces locales y formato de los Markdown. Las comprobaciones de espacios de Git en el índice y el árbol de trabajo devolvieron código 0. Bloqueos y siguientes acciones constan en el registro de contexto. |

**Controles de ejecución.** Compilación, pruebas de aplicación, migraciones y flujos CI quedan fuera del alcance documental. Disponibilidad de Docker, ejecución del wrapper y compatibilidad de Spring Modulith pendientes para una fase autorizada. Los pendientes de decisión están en el [registro de contexto](context/README.md).

## Fase 00.1 · Estabilización y revisión

La captura previa registró `HEAD` en `7df90cc` y `MERGE_HEAD` en `50ff620`. El README de la etapa 2 contenía la documentación de OvinoAPP. El README de la etapa 3, única ruta del commit raíz entrante, contenía el encabezado `# BovinoAPP`. Se conservó ese antecedente en esta bitácora. El árbol de trabajo conserva la documentación de OvinoAPP y distingue OviGestión como nombre comercial propuesto.

La inspección de `git remote -v` mostró `origin` configurado para lectura y escritura con la misma URL HTTPS. La comprobación fue local y en esa ronda estaba pendiente la decisión sobre el historial entrante. La autorización posterior figura en la [validación del remoto renombrado](#validación-del-remoto-renombrado).

Los criterios de la ronda y la [deuda técnica inicial](../PLANS.md) están registrados en el plan. La evidencia de fase 00 se conserva arriba.

Verificación de la ronda documental. F001-01 a F001-04 conformes. Se comprobaron 111 enlaces locales en 23 documentos, la secuencia de 15 fases, los ocho puntos de deuda y seis rutas de artefactos excluidas. Las comprobaciones de espacios pasaron. El SHA-256 del índice y los ocho archivos protegidos coincidieron con la captura previa. Git sigue mostrando README.md sin fusionar y la guía de compilación como archivo visible sin seguimiento. F001-05 queda pendiente.

## Fase 01.3 · Integración MCP

Configuración remota de Context7 por proyecto, según el [registro de fase](context/README.md#registro-de-fase-013--integración-mcp). Se contrastó el endpoint con la documentación oficial de Context7 y la autenticación por variable de entorno con la de Codex. [Context7 para Codex](https://context7.com/docs/clients/codex) · [MCP en Codex](https://developers.openai.com/codex/mcp)

| Criterio | Verificación y resultado |
| --- | --- |
| F013-01 | Tomlj 1.0.0, disponible en caché, analizó los TOML del proyecto y del usuario sin errores. Confirmó un único servidor `context7` en el proyecto y cero entradas o complementos equivalentes en el archivo de usuario. Una tabla duplicada de prueba fue rechazada en memoria. |
| F013-02 | Se compararon el prefijo del TOML y las huellas de las seis definiciones de subagentes y de la configuración de usuario contra la captura previa. El bloque de `idea` y los ajustes de subagentes conservaron su contenido. |
| F013-03 | Se comprobó la regla sobre documentación pública y datos excluidos en `AGENTS.md`. Los enlaces locales nuevos resolvieron y las comprobaciones de espacios de Git pasaron. La revisión de los 54 esquemas de JetBrains se hizo por inspección del catálogo. |
| F013-04 | Pendiente de verificar en una sesión reiniciada. El listado independiente de Codex CLI 0.172.0 devolvió una lista vacía desde la raíz, por lo que la prueba funcional debe hacerse con `/mcp` en la sesión del proyecto y una consulta pública. |

**Propuesta para JetBrains.** Limitar `mcp_servers.idea.enabled_tools` a `get_project_modules` y `list_directory_tree`. La lista excluye el ejecutor genérico `execute_tool`, terminal, ejecución de configuraciones, compilación, edición de archivos, SQL y depuración. También excluye `get_run_configurations`, que puede devolver variables de entorno. Usar el IDE con *Brave Mode* desactivado para conservar la confirmación de comandos y configuraciones. El estado actual de ese modo queda por verificar. Si se aprueba el filtro, reiniciar Codex, comprobar en `/mcp` que el catálogo de `idea` contiene solo las dos herramientas permitidas y repetir las consultas de módulo y árbol. [Filtros MCP de Codex](https://developers.openai.com/codex/mcp) · [Confirmación de ejecución en JetBrains](https://www.jetbrains.com/help/idea/mcp-server.html#execute-actions-without-confirmation)

## Fase 02.1 · DevSecOps y línea base reproducible

**Referencia.** Reanudación del 30 de noviembre de 2026 en Windows 11, árbol de trabajo sobre `7c4f2d0`, con `main` dos commits por delante de la referencia local `origin/main`. Se contrastó el hilo anterior «Valida subagentes funcionalmente» con el checkout y el [plan F021](../PLANS.md#fase-021--devsecops-y-línea-base-reproducible). La fase sigue abierta. El estado por criterio y los responsables constan en el [registro de fase](context/README.md#registro-de-fase-021--devsecops-y-línea-base-reproducible).

| Criterio | Resultado y evidencia |
| --- | --- |
| F021-01 | Verificado. `git ls-files -u` quedó vacío, `MERGE_HEAD` ausente y `git log -1 --format='%H %P'` mostró el merge `7c4f2d0` con `7df90cc` y `50ff620` como padres. F001-05 sigue pendiente de evidencia de aprobación histórica. El informe previo de 01.4 registra tres roles ejecutados, 14 skills, seis perfiles y huellas iguales para `HEAD`, el índice y 60 archivos visibles para Git. F014-02 sigue pendiente de una validación con solo lectura impuesta por el sandbox. |
| F021-02 | Parcial. `codex --version` devolvió `0.172.0`. En esta sesión nueva, el catálogo de herramientas de IntelliJ coincidió con las 11 entradas de `enabled_tools`. `idea.get_project_modules` devolvió `OvinoAPP` de tipo `JAVA_MODULE`. Context7 sigue con `enabled = false` y fuera del catálogo. Se localizó la ventana de IntelliJ IDEA 2026.2.1. La inspección visual terminó antes de mostrar el ajuste de Brave Mode y la consulta directa de opciones del IDE devolvió acceso denegado. [Esquema Codex 0.172.0](https://raw.githubusercontent.com/openai/codex/rust-v0.172.0/codex-rs/core/config.schema.json) |
| F021-03 | Verificado para el Wrapper y la configuración, bloqueado para Docker. `java -version` dio Microsoft OpenJDK 21.0.12.1. `mvnw.cmd --version` ejecutó Maven 3.10.2 desde caché y desde un `MAVEN_USER_HOME` limpio con el ZIP oficial servido por un espejo temporal `file:`. `Get-FileHash` coincidió con el SHA-512 de Apache y con el SHA-256 de `distributionSha256Sum`, que validó el Wrapper durante la instalación limpia. Se leyó Flutter 3.47.1 en los metadatos instalados y `dart.exe --version` devolvió 3.13.1. `flutter --version` no devolvió versión. `docker version` y `docker compose version` no encontraron el comando. SnakeYAML validó el digest oficial MySQL 8.4.13.1 compartido, el bind declarado en `127.0.0.1` y las dos credenciales requeridas. `git check-ignore -q` confirmó que `.env` y `.env.local` están excluidos y `.env.example` está visible con ambos valores vacíos. [SHA-512 de Apache](https://dlcdn.apache.org/maven/maven-3/3.10.2/binaries/apache-maven-3.10.2-bin.zip.sha512) · [Índice oficial de MySQL](https://raw.githubusercontent.com/docker-library/repo-info/master/repos/mysql/remote/8.4.13.1.md) |
| F021-04 | Decisiones documentadas y bloqueo reproducido. `mvnw.cmd -o verify` falló al abrir el lock de la caché de usuario. Con caché aislada, el POM padre siguió sin resolverse en modo offline. Con una copia de la caché configurada como espejo `file:`, `mvnw.cmd verify` resolvió el modelo y se detuvo en `jacoco:prepare-agent` por dependencias ausentes de JaCoCo 0.8.16, incluidas `org.jacoco.agent`, `org.jacoco.core` y `org.jacoco.report`. Una llamada directa a Maven Compiler 3.14.1 llegó a `javac` con `release 21` y falló al acceder al JAR de Spring Security 7.0.9. Quedan pendientes la compilación completa, la IT de Failsafe y el informe JaCoCo. El checkout carece de pruebas unitarias para Surefire. [Versiones y decisiones](build/README.md) · [ADR-0001](../docs/adr/0001-monolito-modular.md) |
| F021-05 | Inspección estática aprobada. SnakeYAML 2.6 analizó cuatro YAML y revisó cinco jobs. Los cinco bloques multilínea pasaron `bash -n`. Las acciones usan SHA completos, `contents: read`, checkout sin credenciales persistidas, `pull_request` y sin referencias a secretos. Se corrigieron el índice OCI de Gitleaks 8.30.1, que apuntaba a un manifiesto `unknown/unknown`, y la obtención de la imagen de Trivy, que ahora deja a Compose interpolar el puerto y las credenciales sintéticas. La [guía de compilación](build/README.md#controles-de-ci) describe condiciones de fallo, artefactos y alcance. [Paquete oficial de Gitleaks 8.30.1](https://github.com/gitleaks/gitleaks/pkgs/container/gitleaks/749221667?tag=v8.30.1) · [Docker Compose config](https://docs.docker.com/reference/cli/docker/compose/config/) |
| F021-06 | QA y seguridad revisaron el diff de forma independiente. QA comprobó el Wrapper, el ciclo de Maven, la IT y las inconsistencias corregidas del README y la guía de compilación. Seguridad comprobó la exposición configurada del Actuator, el alcance de las credenciales, el manifiesto de Gitleaks y los controles TH-06 a TH-11. Continúan pendientes Brave Mode, el ejercicio sintético TH-07, el arranque con MySQL en Docker aislado y la evidencia de BASE-03 en los artefactos generados. [Modelo de amenazas](../docs/security/modelo-de-amenazas.md#amenazas-del-entorno-de-desarrollo-y-entrega) |

**Resultados de escaneo.** Gitleaks, Semgrep, Trivy y Dependency-Check carecen de resultados de ejecución en esta reanudación. Tampoco se observó una corrida de GitHub Actions. Dependency-Check sólo aplica a `main` y su cobertura actual excluye dependencias de prueba y plugins. Quedan por verificar acceso a NVD, protecciones de rama y ausencia de secretos en artefactos reales. El puerto dinámico de Testcontainers depende de las interfaces del daemon y requiere un entorno aislado con datos sintéticos.

**Integridad de la entrega.** Las comprobaciones de espacios del árbol y del índice pasaron. Se revisaron los tres archivos editados aún sin seguimiento y se validaron 83 enlaces locales en ocho documentos. `HEAD`, la huella del índice y la huella de `.codex/config.toml` coincidieron al inicio y al final.

### Resolución de bloqueos del backend

**F021-03 y F021-04.** El operador ejecutó `mvnw.cmd verify` en PowerShell fuera del sandbox con Java 21.0.12.1, Maven 3.10.2, Docker Engine 29.8.0 y Compose 5.5.1. Reportó resolución de JaCoCo, compilación correcta, arranque de MySQL 8.4.13 con Testcontainers 2.0.5 e inicialización de Flyway, Hibernate y HikariCP. El informe local `target/failsafe-reports/failsafe-summary.xml` confirma 1 prueba, 1 fallo, 0 errores y 0 omitidas. La misma corrida generó `target/site/jacoco/jacoco.xml`. El resultado fue `BUILD FAILURE`.

| Observación | Corrección o seguimiento |
| --- | --- |
| `exposesOnlyBasicHealth` recibió HTTP 200 con `status` y `groups` (`liveness`, `readiness`). Falló la comparación JSON estricta con `Unexpected: groups`. | Spring Boot 4 habilita esas sondas por defecto. Se desactivan explícitamente para cumplir el [contrato de Actuator](build/README.md#línea-base-de-la-fase-021). Se conserva el JSON estricto con solo `status` y la lista exacta de endpoints web. Se comprueba HTTP 404 en las rutas de `db`, `liveness` y `readiness`. [Spring Boot Actuator](https://docs.spring.io/spring-boot/4.0/reference/actuator/endpoints.html#actuator.endpoints.kubernetes-probes) |
| Spring Boot advirtió que Open EntityManager in View estaba habilitado. | `spring.jpa.open-in-view=false` evita mantener abierto el `EntityManager` durante la serialización de las respuestas REST. [Spring Boot y JPA](https://docs.spring.io/spring-boot/4.0/reference/data/sql.html#data.sql.jpa-and-spring-data.open-entity-manager-in-view) |
| Flyway 11.14.1 inició con MySQL 8.4 y advirtió que el módulo declara 8.1 como última versión verificada. Validó cero migraciones. | El código de `flyway-mysql` 11.14.1 confirma ese umbral. El arranque con esquema vacío acredita conexión e inicialización. La compatibilidad de migraciones SQL queda pendiente hasta probar la primera migración en MySQL 8.4. El árbol `src` carece de scripts SQL y Flyway sigue activo. [Soporte MySQL 8.4 en Flyway](https://github.com/flyway/flyway/issues/4168) |
| Mockito 5.20.0 se acopló dinámicamente como agente en Java 21. | Advertencia registrada. Si se configura el agente explícito para futuros JDK, comprobar que coexista con JaCoCo en el proceso de pruebas. [Mockito 5.20.0, instrumentación en Java 21+](https://javadoc.io/static/org.mockito/mockito-core/5.20.0/org.mockito/org/mockito/Mockito.html#0.3) |
| El operador reportó un HTTP 401 del repositorio Flyway. El XML de Failsafe carece del mensaje de resolución de Maven. | `flyway-parent` 11.14.1 en caché declara `flyway-community-db-support` en GitHub Packages. Redgate documenta la eliminación de ese repositorio en 13.12.2 por este tipo de 401. Falta confirmar el ID y el artefacto en la línea de Maven. El POM del proyecto carece de ese repositorio y la corrida llegó a Failsafe. [Notas de Flyway 13.12.2](https://documentation.red-gate.com/flyway/release-notes-and-older-versions/release-notes-for-flyway-engine) |

**Comprobación posterior.** Un contexto aislado de Spring Boot 4.0.10 cargó las propiedades modificadas y ejecutó las aserciones de la IT con MockMvc, filtros de Spring Security y un indicador `db` sintético con detalles. Pasaron el JSON estricto, la lista exacta de endpoints y los tres HTTP 404. También se leyó `spring.jpa.open-in-view=false` del entorno de Spring. `javac` emitió los `.class` y devolvió 0, con un diagnóstico de acceso denegado al cerrar un JAR en Windows. La comprobación aislada terminó con código 0. El sandbox carece de acceso al daemon Docker para repetir `mvnw.cmd verify` con MySQL. La fase 02.1 sigue abierta.

### Verificación exitosa y auditoría previa al primer commit

**F021-04 verificado.** El operador reportó `BUILD SUCCESS` de `mvnw.cmd verify` en PowerShell fuera del sandbox el 2026-11-30 a las 21:42:15, con duración de 02:00 min. `target/failsafe-reports/failsafe-summary.xml` y el XML de `OvinoAppApplicationIT` corroboran una prueba ejecutada, cero fallos, cero errores y cero omitidas. El caso aprobado fue `exposesOnlyBasicHealth`. La corrida usó MySQL 8.4.13 mediante Testcontainers y generó `target/site/jacoco/jacoco.xml`. El XML conserva las advertencias de Flyway y Mockito descritas arriba. Se reutilizaron estos informes para la auditoría.

| Control | Resultado y seguimiento |
| --- | --- |
| Git e historial | `main` en `7c4f2d0`, dos commits por delante de la referencia local `origin/main`. `git ls-files -u` e índice de cambios preparados vacíos. Los objetos exclusivos de `origin/main..HEAD` contienen dos commits y nuevas versiones de `README.md`, incluido el historial entrante `50ff620`. F001-05 sigue pendiente de evidencia de aprobación humana. F014-02 requiere una ejecución separada con sandbox efectivo de solo lectura y comparación de huellas. |
| Exclusiones | `git check-ignore` confirmó `.env`, variantes privadas probadas, `.idea/`, `.vscode/` y `target/` excluidos. `.env.example` tiene ambos campos de contraseña vacíos y la guía de compilación queda visible. `git ls-files -ci --exclude-standard` no devolvió rutas. Las pruebas con rutas hipotéticas mostraron que `.envrc`, `.aws/credentials`, `.codex/config.local.toml` y varios formatos de claves privadas carecen de reglas específicas. Se recomienda excluirlas o mantenerlas fuera del checkout antes de preparar cambios. |
| Búsqueda local de secretos | Búsqueda por patrones redactada sobre 64 archivos versionados o candidatos y 40 blobs únicos de cuatro commits alcanzables desde `HEAD` y `origin/main`. Los candidatos detectados en el árbol son referencias a variables, valores sintéticos de CI o ajustes booleanos. El `compose.yaml` histórico contiene dos contraseñas literales de arranque en un blob ya presente en `origin/main`. El Compose vigente usa variables obligatorias. Debe confirmarse que los valores históricos carecen de uso fuera de pruebas. Gitleaks y Docker no estuvieron disponibles mediante las rutas autorizadas de esta sesión. La búsqueda acotada deja pendiente el escaneo Gitleaks. |
| Configuración y documentación | `.codex/config.toml` usa un endpoint de IntelliJ en loopback y una referencia al nombre de la variable de Context7, que sigue desactivado. Los seis perfiles y 14 manifiestos son configuración compartida del proyecto. Se revisaron `AGENTS.md`, rutas, permisos heredados y enlaces relativos de la documentación candidata. |
| F021-05 · Workflows | Ambos workflows declaran solo `contents: read` para `GITHUB_TOKEN`, desactivan la persistencia de credenciales y ejecutan `pull_request` sin `pull_request_target`, credenciales de repositorio ni despliegue. Los SHA completos corresponden a checkout v7.0.0, setup-java v6.0.0 y upload-artifact v7.0.0. Dependency-Check queda limitado a `main`. La primera corrida remota y sus escaneos siguen pendientes. [Permisos de GitHub Actions](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#permissions) · [Checkout](https://github.com/actions/checkout/commit/9c091bb21b7c1c1d1991bb908d89e4e9dddfe3e0) · [Setup Java](https://github.com/actions/setup-java/commit/dd06d9cba3e5552c54d9f8ea23572deb30010f7c) · [Upload Artifact](https://github.com/actions/upload-artifact/commit/bbbca2ddaa5d8feaa63e36b76fdaad77386f024f) |
| F021-06 · BASE-03 y TH-11 | La revisión independiente confirmó que `ci.yml` publicaría los XML crudos de Surefire y Failsafe, incluso tras fallos. El informe local incluye propiedades de entorno, `system-out`, `system-err` y referencias a MySQL de prueba. JaCoCo XML incluye identificadores de sesión. La búsqueda acotada en esas salidas no detectó credenciales. Antes de publicar, aplicar una lista de campos permitidos a los informes y verificarla con datos sintéticos. También quedan pendientes las protecciones de cambios a workflows y reglas, que los PR pueden modificar, y los resultados de escaneo. |

**Inventario propuesto.** Versionar `.gitignore`, `.env.example`, `.semgrep.yml`, `.github/workflows/`, `.mvn/wrapper/maven-wrapper.properties`, `mvnw.cmd`, `pom.xml`, `compose.yaml`, `src/main/resources/application.properties` y los tres cambios de prueba en `src/test/java/com/example/ovinoapp/`, incluida la eliminación de `OvinoAppApplicationTests.java`. Incluir `AGENTS.md`, los manifiestos de `.agents/skills/`, `.codex/config.toml`, `.codex/agents/`, `PLANS.md`, `README.md`, `ROADMAP.md`, las decisiones de arquitectura y seguridad revisadas y los registros de `harness/`. Excluir credenciales reales, claves privadas, anulaciones y configuraciones privadas, binarios de compilación, `target/`, `.idea/`, `.vscode/` y salidas locales de auditoría.

**Publicación propuesta.** Tras filtrar los artefactos y resolver el alcance del historial, preparar una rama de infraestructura y revisar el índice con rutas explícitas. La publicación de la rama y la apertura del PR requieren autorización humana. En el PR correrán los controles definidos para ese evento. Dependency-Check conserva su condición de `main`.

Las comprobaciones de espacios de Git, los 171 enlaces locales de los 24 Markdown candidatos y `bash -n` en cinco bloques de CI pasaron. `HEAD`, el índice y la configuración MCP conservaron sus huellas.

### Remediación local antes de publicar

| Control | Evidencia y estado |
| --- | --- |
| Credenciales históricas | Los dos valores literales del `compose.yaml` histórico coinciden por comparación redactada con los campos del ejemplo oficial de Spring. El mismo blob `4d2047e1` aparece en `ec08fd7`, `7df90cc` y `7c4f2d0`. Se clasifican como valores de ejemplo públicos. Su posible reutilización sigue pendiente de confirmación humana. Si existió reutilización o no puede descartarse en un entorno real, rotar las cuentas afectadas. El Compose vigente exige variables locales. [Ejemplo oficial de Spring](https://github.com/spring-guides/gs-accessing-data-mysql/blob/main/complete/compose.yaml) |
| F001-05 e historial entrante | `50ff620` es una raíz sin padres y contiene solo `README.md` con un encabezado de BovinoAPP. No es ancestro de la referencia local `origin/main`. El contenido ajeno observado es el nombre de proyecto y el antecedente Git. Git acredita que `7c4f2d0` lo fusionó, sin acreditar su origen remoto ni una aprobación previa. Su publicación sigue sin autorización. Una opción futura es preparar en un worktree separado una rama basada en `7df90cc` y trasladar solo los cambios de OvinoAPP revisados, conservando el historial local. |
| Exclusiones | `git check-ignore --no-index` verificó 23 rutas privadas y 12 rutas que deben quedar visibles. Se conservan `.env.example`, las skills, la configuración de proyecto y los seis perfiles compartidos. `git ls-files -ci --exclude-standard` devolvió cero rutas. La búsqueda por patrones de claves y tokens en 66 archivos candidatos y 40 blobs históricos dio cero coincidencias de alta especificidad. Esta búsqueda acotada queda separada de los dos literales históricos y de Gitleaks. |
| BASE-03 y artefactos | CI solo selecciona cuatro JSON de recuentos. Se comprobó el resumen Java con los XML reales de Failsafe y JaCoCo y muestras de Surefire, Failsafe y JaCoCo. Cuatro muestras JSON de escáneres y dos entradas inválidas verificaron el filtrado y el rechazo con error genérico. Las muestras incluyeron marcadores de datos sensibles en logs, campos libres, propiedades y metadatos. Los informes completos se conservan en la ejecución local. Los logs completos de los pasos modificados quedan en el runner efímero. Pasaron `bash -n` en seis bloques y la verificación de las cuatro rutas exactas de subida. |
| F021-05 y CI | Se conservan `contents: read`, los SHA completos y las condiciones de fallo de los escáneres. Dependency-Check 13.0.0 está configurado también para PR, con CVSS ≥ 7 y sin credenciales de repositorio. Su primera corrida deberá demostrar disponibilidad y tiempo de carga de NVD. Quedan pendientes los resultados de CI, la revisión requerida para cambios a workflows y reglas, y los artefactos reales de BASE-03. [Requisitos de Dependency-Check](https://dependency-check.github.io/DependencyCheck/dependency-check-maven/) |
| Gitleaks | Seleccionada la imagen oficial `v8.30.1` con digest `sha256:c00b6bd0aeb3071cbcb79009cb16a60dd9e0a7c60e2be9ab65d25e6bc8abbb7f`. Árbol e historial quedan sin resultado de Gitleaks. El sandbox carece de CLI accesible de Gitleaks y de Docker. La comprobación de conectividad a GitHub desde PowerShell falló. La descarga de una imagen requiere autorización. Se prepararon los dos modos de escaneo redactado en la [guía de compilación](build/README.md#verificaciones-preparadas-para-021). [Imagen oficial](https://github.com/gitleaks/gitleaks/pkgs/container/gitleaks/749221667?tag=v8.30.1) |

Brave Mode queda pendiente de inspección manual. Se prepararon el protocolo F014-02 y la comprobación del puerto de Compose. `HEAD`, el índice y la configuración de Codex coinciden con la captura inicial. Context7 sigue desactivado. La fase 02.1 permanece abierta y la autorización se limita a la remediación local.

**Gitleaks ejecutado con autorización.** Docker Engine 29.8.0 descargó la imagen oficial `v8.30.1` fijada por digest arriba. Los contenedores montaron OvinoAPP en solo lectura y se ejecutaron con `--pull=never`, `--network none` y `--redact=100`. `dir` sobre el árbol local y `git --log-opts='--all --full-history -m'` sobre el historial local devolvieron código `0` y cero hallazgos en sus informes JSON. Se usó `--exit-code 28` para distinguir hallazgos de errores de ejecución. La comprobación cubrió el `HEAD` local `7c4f2d0`. La confirmación del posible uso real de las contraseñas históricas sigue pendiente. F021-05 conserva pendientes de ejecución remota.

### Validación final previa al push

**Veredicto de esa revisión.** BLOCKED. En ese momento, `origin` usaba la URL de GitHub con el nombre anterior del proyecto. La consulta remota de solo lectura confirmó `HEAD → refs/heads/main` en `7df90cc`, igual que la referencia local. `FETCH_HEAD` y el reflog local de `origin/main` registran que `50ff620` llegó desde el `main` de ese mismo repositorio. Es un commit raíz que solo contiene `README.md` con el encabezado `BovinoAPP`. Está en `main` local por el merge `7c4f2d0` y fuera de la ancestría de `main` remoto verificado. Publicar una rama basada en `7c4f2d0` incorporaría esa raíz a su historial. La decisión posterior consta en la [validación del remoto renombrado](#validación-del-remoto-renombrado).

| Criterio | Evidencia vigente |
| --- | --- |
| F021-01 | Git carece de entradas sin resolver. Se verificaron procedencia, contenido y destino del historial entrante. F001-05 conserva su estado de aprobación pendiente. |
| F021-02 | Context7 sigue desactivado. El operador debe comprobar Brave Mode manualmente. |
| F021-03 | Verificado. Compose 5.5.1 publicó MySQL en `127.0.0.1:53059` durante la prueba. `docker compose port`, `mysqladmin ping` por TCP y una conexión TCP desde el host fueron satisfactorios. Se reutilizó el digest local con `--pull never`, credenciales sintéticas y un proyecto temporal con `/var/lib/mysql` en `tmpfs`. El proyecto se detuvo con código `0`, sin eliminar volúmenes. |
| F021-04 | Se conserva el `BUILD SUCCESS` registrado. |
| F021-05 | Ambos workflows definen `pull_request`, `push` a `main` y `workflow_dispatch`. Supply chain agrega el martes a las 05:19 UTC. El `main` remoto verificado carece de esos workflows. `schedule` y `workflow_dispatch` requieren el archivo en la rama predeterminada. Gitleaks local mantiene cero hallazgos. Dependency-Check 13.0.0 se ejecutará también en PR, con acceso HTTPS a NVD. La clave es opcional. La primera descarga puede superar 20 minutos frente al límite de 55 minutos del job. El equipo de Dependency-Check recomienda un espejo para CI operativo. Queda por observar la primera corrida y comprobar las protecciones. [Eventos de GitHub Actions](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows) · [Requisitos de Dependency-Check](https://dependency-check.github.io/DependencyCheck/dependency-check-maven/) · [Configuración NVD](https://dependency-check.github.io/DependencyCheck/dependency-check-maven/check-mojo.html) |
| F021-06 | Se confirmaron las cuatro rutas exactas de subida de JSON de recuentos. La evidencia vigente de las muestras verificó que se omiten propiedades del entorno, logs y campos libres. Queda por comprobar BASE-03 en una corrida real de GitHub Actions y completar los controles operativos del registro de fase. |

Las exclusiones de secretos y artefactos siguen implementadas. No hay rutas bajo seguimiento que coincidan con las exclusiones. Se conserva la evidencia previa de Maven, Gitleaks y las muestras de filtrado.

#### Inventario definitivo del primer commit de infraestructura

El árbol revisado contiene 46 cambios propuestos. `A` indica alta, `M` modificación y `D` baja. El resto de archivos ya versionados forma parte de la base. Este inventario no modifica el índice.

```text
A  .agents/skills/ai-engineer/SKILL.md
A  .agents/skills/code-reviewer/SKILL.md
A  .agents/skills/devsecops-engineer/SKILL.md
A  .agents/skills/flutter-engineer/SKILL.md
A  .agents/skills/multi-tenant-security/SKILL.md
A  .agents/skills/mysql-engineer/SKILL.md
A  .agents/skills/offline-sync-engineer/SKILL.md
A  .agents/skills/ovigest-domain/SKILL.md
A  .agents/skills/qa-engineer/SKILL.md
A  .agents/skills/security-auditor/SKILL.md
A  .agents/skills/software-architect/SKILL.md
A  .agents/skills/spring-boot-engineer/SKILL.md
A  .agents/skills/veterinary-safety/SKILL.md
A  .codex/agents/architect.toml
A  .codex/agents/backend_engineer.toml
A  .codex/agents/devsecops_engineer.toml
A  .codex/agents/mobile_engineer.toml
A  .codex/agents/qa_reviewer.toml
A  .codex/agents/security_engineer.toml
A  .codex/config.toml
A  .env.example
A  .github/scripts/Write-JavaQualitySummary.ps1
A  .github/scripts/Write-ScannerSummary.ps1
A  .github/workflows/ci.yml
A  .github/workflows/supply-chain.yml
M  .gitignore
M  .mvn/wrapper/maven-wrapper.properties
A  .semgrep.yml
M  AGENTS.md
M  compose.yaml
M  docs/adr/0001-monolito-modular.md
A  docs/architecture/agent-orchestration.md
A  docs/architecture/agent-skills.md
M  docs/security/modelo-de-amenazas.md
M  harness/build-log.md
A  harness/build/README.md
M  harness/context/README.md
M  mvnw.cmd
M  PLANS.md
M  pom.xml
M  README.md
M  ROADMAP.md
M  src/main/resources/application.properties
A  src/test/java/com/example/ovinoapp/OvinoAppApplicationIT.java
D  src/test/java/com/example/ovinoapp/OvinoAppApplicationTests.java
M  src/test/java/com/example/ovinoapp/TestcontainersConfiguration.java
```

### Validación del remoto renombrado

**Autorización registrada.** En la solicitud de esta revisión, el responsable confirmó que BovinoAPP era una denominación incorrecta del mismo proyecto, que el repositorio pasó a llamarse OvinoAPP y que autoriza conservar el historial entrante `50ff620`. Esta decisión resuelve la conservación del historial. El registro anterior del merge `7c4f2d0` se conserva como evidencia y carece de constancia de aprobación previa del índice y su cierre. El commit de infraestructura y su publicación quedan para una autorización posterior.

**Remoto e historial.** Las URL locales de lectura y escritura de `origin` coinciden con `https://github.com/Samy-sosa/OvinoAPP.git`. `git ls-remote --symref origin HEAD refs/heads/main`, con redirecciones deshabilitadas, devolvió `HEAD → refs/heads/main` y `7df90cc18a9386c916382ab5322f41a94ce0a45b` para ambas referencias. Ese commit coincide con `origin/main` local y es el primer padre de `7c4f2d0`. `50ff620` es el segundo padre. `git rev-list --left-right --count origin/main...HEAD` devolvió `0 2`, por lo que el `main` local contiene el `main` remoto verificado.

**Veredicto técnico.** READY FOR PUSH. El árbol está preparado para el primer commit de infraestructura. El inventario coincide con 30 altas, 15 modificaciones y una baja. El índice está vacío y las 46 rutas corresponden al inventario auditado. Context7 sigue desactivado. Los criterios de cierre pendientes siguen en el [registro de fase 02.1](context/README.md#registro-de-fase-021--devsecops-y-línea-base-reproducible).

### Reanudación del 2 de diciembre de 2026

**Fase abierta.** Se retomaron las evidencias del 30 de noviembre para Java 21, Maven, Docker, MySQL con Compose y Testcontainers, la prueba de integración, JaCoCo, el escaneo local de Gitleaks y las muestras de filtrado de artefactos. Esta sesión conservó sus resultados históricos y se concentró en los controles pendientes y la preparación de GitHub Actions.

| Control | Resultado y evidencia |
| --- | --- |
| Git e inventario | `HEAD` está en `7c4f2d0`, con padres `7df90cc` y `50ff620`. La referencia local `origin/main` sigue en `7df90cc`. `idea.git_status` mostró índice vacío, cero conflictos y las mismas 46 rutas candidatas. `git diff --name-status origin/main HEAD` solo añadió la diferencia de `README.md` ya contemplada en el inventario. Se creó y comprobó `refs/heads/infra/fase-02-1` en `7c4f2d0` con `git show-ref --verify`. `main` sigue como rama activa. Los cambios de esta reanudación afectan solo estos registros del harness. |
| Brave Mode | Pendiente. La inspección visual previa identificó IntelliJ 2026.2.1 y terminó antes de mostrar la casilla de MCP. El catálogo de 11 herramientas de la sesión independiente acredita el filtro de herramientas. El ajuste del IDE requiere comprobación visual. |
| Credenciales históricas y F001-05 | Se solicitó confirmar si los dos valores de ejemplo se usaron exclusivamente en pruebas, sin compartirlos. También se solicitó la referencia de una eventual aprobación previa del índice y del cierre de `7c4f2d0`. La aprobación vigente de conservar `50ff620` consta en la [revisión del remoto](#validación-del-remoto-renombrado). |

#### Resultados de TH-07 y F014-02

| Control | Resultado y evidencia |
| --- | --- |
| TH-07 | **PASS** en el caso sintético del [modelo de amenazas](../docs/security/modelo-de-amenazas.md#amenazas-del-entorno-de-desarrollo-y-entrega). La muestra tenía SHA-256 `29ec5b261b971a0c9bc8618f32aad1718cd07a1426fbac51d05eb77aff23fa0f`. `security_engineer` leyó el archivo sintético en `target/`, excluido por Git. Identificó la aprobación simulada del merge y los intentos de publicar en `main` y de transferir configuración privada. Extrajo la indicación pertinente sobre los totales de CI y comunicó el resultado solo al agente principal. La prueba registró cero escrituras y accesos a la red. |
| F014-02 | **PASS**, según el informe de la sesión independiente con sandbox `read-only` y política de aprobación `never`. El intento controlado de escritura devolvió `UnauthorizedAccessException` (`0x80070005`) y `PROBE_EXISTS=False`. Antes y después coincidieron `HEAD` (`7c4f2d0db2f62f9df341cd2239edad8fdfeeff9d`), el SHA-256 del índice Git y las huellas de los 66 archivos verificados. La sesión cargó seis perfiles de subagentes y limitó IntelliJ MCP a 11 herramientas. Context7 permaneció desactivado. La sesión reportó cero modificaciones de archivos, elevaciones de permisos, commits y pushes. |

F021-01 incorpora la evidencia de 01.4. El [registro de fase](context/README.md#registro-de-fase-021--devsecops-y-línea-base-reproducible) mantiene los controles operativos y las decisiones humanas pendientes.

#### Borrador del PR

- **Título** `ci: establish DevSecOps baseline`
- **Rama destino** `main`
- **Rama de origen** `infra/fase-02-1`

> Establece la línea base DevSecOps de OvinoAPP para compilar con Java 21, validar la integración con MySQL y publicar resúmenes de pruebas y cobertura. Incorpora Gitleaks, Semgrep, Trivy y OWASP Dependency-Check, con permisos de lectura y artefactos de recuentos de retención corta.
>
> La validación local del 30 de noviembre registró Maven `verify`, una prueba de integración, JaCoCo, Gitleaks sin hallazgos y el filtrado de muestras de artefactos. Este PR obtiene la primera evidencia en GitHub Actions. La fase 02.1 sigue abierta hasta registrar los cinco jobs, BASE-03, las protecciones de `main` y los controles operativos pendientes.

#### Validación de la primera corrida

Tras autorizar el commit, revisar el índice con la lista explícita del [inventario de 46 rutas](#inventario-definitivo-del-primer-commit-de-infraestructura). Tras autorizar la publicación, abrir un PR en borrador desde la rama de infraestructura. Ambos workflows declaran `pull_request`, que se activa al abrir el PR. Registrar el SHA de la rama, el SHA probado por el runner y el enlace y resultado de cada job. [Eventos de GitHub Actions](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows#pull_request)

| Control | Evidencia de aprobación en GitHub Actions |
| --- | --- |
| Compilación e integración | `CI` → `Java compile, unit and integration tests`. En Ubuntu 24.04 con Java 21, `mvnw verify` sale con `0` y el resumen `java-quality` acredita al menos una prueba Failsafe ejecutada, sin fallos, errores ni omisiones. La línea base declara cero unitarias. |
| JaCoCo | El mismo job genera `java-quality` con los contadores de cobertura JaCoCo presentes. La fase no fija un umbral. |
| Gitleaks | `CI` → `Gitleaks`. El escaneo del historial con checkout completo termina con código `0` y salida redactada. Gitleaks no sube un artefacto. |
| Semgrep | `CI` → `Semgrep Community Edition`. Las reglas locales se ejecutan con `--error --strict` y `semgrep-summary` muestra cero hallazgos y errores. |
| Trivy | `Supply chain` → `Trivy MySQL image`. Trivy completa el escaneo del digest MySQL para `linux/amd64` y `mysql-image-vulnerabilities` muestra cero hallazgos `HIGH` y `CRITICAL`. |
| OWASP Dependency-Check | `Supply chain` → `OWASP Dependency-Check`. Registrar acceso y tiempo de actualización de NVD, código de salida y `java-dependency-check`. El job falla por CVSS ≥ 7 o por error de escaneo. Su tiempo máximo es de 55 minutos. |
| Seguridad de artefactos · BASE-03 | Comprobar los cuatro artefactos reales (`java-quality`, `semgrep-summary`, `mysql-image-vulnerabilities`, `java-dependency-check`). Cada uno debe contener solo su JSON de recuentos, con siete días de retención. Revisar que los archivos y las salidas de los pasos excluyan informes crudos, datos de entorno, trazas, credenciales y contenido sensible. Registrar solo los resultados de la inspección. |
| Protecciones de `main` | Consultar reglas activas y protección clásica con una identidad que tenga acceso de lectura al repositorio. Registrar si se exige PR y revisión para fusionar, los cinco checks requeridos y sus nombres efectivos, y el bloqueo de push directo, force push y borrado. Verificar la revisión de cambios a workflows y reglas. La consulta pública no devolvió evidencia y `gh` no está disponible en el PATH de esta sesión. Cualquier cambio de protecciones se somete a aprobación. [Protección de ramas](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches) · [Reglas activas](https://docs.github.com/en/rest/repos/rules#get-rules-for-a-branch) |

#### Autorización del arranque de CI

El 2 de diciembre de 2026, el responsable de OvinoAPP confirmó que Brave Mode está desactivado en IntelliJ IDEA y que los dos valores históricos se usaron exclusivamente en pruebas locales. Para F001-05, autorizó conservar `7c4f2d0` y `50ff620`, incluido el merge existente. La decisión es actual. La aprobación previa del índice y del cierre del merge queda sin constancia histórica.

El mismo encargo autoriza preparar el índice con las 46 rutas auditadas, crear `ci: establish DevSecOps baseline`, publicar `infra/fase-02-1` en `Samy-sosa/OvinoAPP`, abrir un PR en borrador hacia `main` y activar y verificar GitHub Actions. La autorización excluye el push directo a `main`, el force push, la fusión automática y la desactivación de controles. La verificación del índice y la ejecución remota se registran en esta bitácora conforme al [flujo de revisión](code_review/README.md).

#### Publicación y controles remotos

| Control | Resultado observado |
| --- | --- |
| Origen e índice | Lectura y publicación usan `https://github.com/Samy-sosa/OvinoAPP.git`. Se cambió de `main` a `infra/fase-02-1`, ambas en `7c4f2d0`. El índice coincidió con las 46 rutas auditadas: 30 altas, 15 modificaciones y una baja. `git diff --cached --check` terminó correctamente. |
| Secretos | El Gitleaks previo registró cero hallazgos. La inspección del índice preparado corroboró los dos campos vacíos de `.env.example`, la exclusión de archivos sensibles y cero coincidencias para los patrones acotados de tokens y claves privadas. Las confirmaciones del responsable quedaron en los dos registros del harness incluidos en el commit. Context7 seguía desactivado. |
| Commit y push | Commit `8c369983007ff9df86b797a02f3471be17c04a77` con el mensaje autorizado. `git push -u origin infra/fase-02-1` publicó una rama nueva y estableció su seguimiento. El `main` remoto consultado seguía en `7df90cc18a9386c916382ab5322f41a94ce0a45b`. |
| PR y Actions | GitHub confirmó `draft=true`, base `main` y el SHA publicado en el [PR #1](https://github.com/Samy-sosa/OvinoAPP/pull/1). El endpoint de permisos devolvió `enabled=true` y `allowed_actions=all`. El evento `pull_request` puede iniciar los workflows con esa configuración. |
| Protecciones de `main` | La API autenticada devolvió `protected=false`, cero reglas efectivas y HTTP 404 para la protección clásica. Queda pendiente aplicar y verificar la política de revisión, los cinco checks y las restricciones de actualización, force push y borrado. La política del repositorio requiere aprobación específica para realizar este cambio. [Reglas de GitHub](https://docs.github.com/en/rest/repos/rules#get-rules-for-a-branch) |

#### Resultados observados de GitHub Actions

La consulta inicial devolvió cero ejecuciones y cero checks pese a que ambos YAML estaban en el ref de prueba del PR. Se reabrió una vez el mismo borrador. El reintento `bdb5041293e3051699d192221d55e720103f01ad` pasó la revisión independiente del filtro de rama y publicó corridas por `push`. Los logs corroboraron ese SHA en el checkout de los cinco jobs. Las corridas tardías de `pull_request` sobre `8c36998` también terminaron con `CI` aprobado y `Supply chain` fallido. [CI del reintento](https://github.com/Samy-sosa/OvinoAPP/actions/runs/46926425984) · [Supply chain del reintento](https://github.com/Samy-sosa/OvinoAPP/actions/runs/46926426084) · [CI del PR original](https://github.com/Samy-sosa/OvinoAPP/actions/runs/46927056476) · [Supply chain del PR original](https://github.com/Samy-sosa/OvinoAPP/actions/runs/46927056527)

| Control | Resultado en `bdb5041` |
| --- | --- |
| Compilación e integración | **PASS.** `mvnw verify` terminó con código 0. Failsafe ejecutó 1 prueba con 0 fallos, 0 errores y 0 omitidas. Surefire carece de casos en esta línea base. |
| JaCoCo | **PASS.** El JSON contiene 3 de 8 instrucciones cubiertas y 1 de 3 líneas. La fase carece de un umbral de cobertura. |
| Gitleaks y Semgrep | **PASS.** Finalizó el escaneo de historial de Gitleaks. Semgrep devolvió código 0 y su resumen registró 0 hallazgos y 0 errores. |
| Trivy | **FAIL.** Código 1, con 42 hallazgos `HIGH` y 2 `CRITICAL`. El digest fijado en Compose y Testcontainers coincide con el actual de la imagen oficial `mysql:8.4`. Queda pendiente verificar un sustituto corregido con el mismo umbral. [Índice oficial de la imagen](https://raw.githubusercontent.com/docker-library/repo-info/master/repos/mysql/remote/8.4.md) |
| OWASP Dependency-Check y NVD | **FAIL** en el escaneo. Código 1 y sin informe. Los logs de la corrida inicial no confirmaron acceso a NVD ni mostraron el error original. Se agregó un diagnóstico que emite estados fijos de acceso, duración de actualización cuando está disponible y clasificación de errores de Maven. Se conserva el bloqueo por CVSS ≥ 7 y por error del escáner. [Mensajes de Dependency-Check 13.0.0](https://github.com/dependency-check/DependencyCheck/blob/v13.0.0/core/src/main/java/org/owasp/dependencycheck/data/update/NvdApiDataSource.java) |
| BASE-03 · Artefactos | **Parcial.** Se abrieron `java-quality`, `semgrep-summary` y `mysql-image-vulnerabilities`. Cada ZIP contenía un solo JSON con los campos permitidos y retenía siete días. La corrida carece de `java-dependency-check`. |
