# OvinoAPP

OviGestión es el nombre comercial propuesto para OvinoAPP.

Plataforma SaaS en desarrollo para la gestión de ganado ovino. La fase 00 establece la documentación y el método de trabajo. El checkout observado contiene el arranque de Spring Boot y pruebas iniciales de contexto.

## Puntos de entrada

| Tema | Documento |
| --- | --- |
| Instrucciones, objetivos y planificación | [AGENTS](AGENTS.md), [GOALS](GOALS.md), [PLANS](PLANS.md), [ROADMAP](ROADMAP.md) |
| Requisitos y lenguaje del dominio | [Requisitos](docs/requirements/README.md), [Dominio](docs/domain/README.md) |
| Diseño y decisiones | [Arquitectura](docs/architecture/README.md), [Datos](docs/database/README.md), [API](docs/api/README.md), [ADR](docs/adr/README.md) |
| Seguridad, contexto y evidencias | [SECURITY](SECURITY.md), [PROMPTS](PROMPTS.md), [Contexto](harness/context/README.md), [Revisión](harness/code_review/README.md), [Bitácora](harness/build-log.md) |

## Estado del stack

| Estado | Evidencia o intención |
| --- | --- |
| Observado en el entorno local | Java 21.0.12.1, comando de Maven local en una ruta de 3.9.12, instalación local de Flutter con metadatos 3.47.1, Dart 3.13.1 y cliente MySQL 8.0.31. La disponibilidad del cliente MySQL no confirma un servidor activo. |
| Declarado en el checkout | [POM](pom.xml) con Java 21, Spring Boot 4.0.10, Security, OAuth2 Resource Server, JPA, Flyway, conector MySQL y Testcontainers. Hay código de prueba JUnit. El [Maven Wrapper](.mvn/wrapper/maven-wrapper.properties) declara Maven 3.10.2. [Compose](compose.yaml) y la [configuración de Testcontainers](src/test/java/com/example/ovinoapp/TestcontainersConfiguration.java) usan la etiqueta `mysql:latest`. |
| Objetivo pendiente de comprobar o incorporar | MySQL 8.4 LTS, Docker y Docker Compose operativos, Spring Modulith con compatibilidad verificada, aplicación Flutter con Riverpod, MVVM, Dio, GoRouter, SQLite y Drift, Firebase Cloud Messaging, OpenAI API y GitHub Actions. La inspección tampoco encontró migraciones Flyway. |

## Comandos desde la raíz

| Acción | Comando | Alcance y prerrequisitos |
| --- | --- | --- |
| Inspección documental | `git status --porcelain=v1 --untracked-files=all` | Ejecutado en fase 00. Muestra cambios visibles para Git. |
| Comprobación del diff | `git diff --check` y `git diff --cached --check` | Usar junto con una inspección explícita de archivos nuevos sin seguimiento. |
| Verificación backend | `sh ./mvnw verify` o `.\mvnw.cmd verify` en PowerShell | Para una fase autorizada. Requiere Java 21, distribución Maven del wrapper y artefactos disponibles en caché o descarga autorizada. La prueba de contexto usa Testcontainers y requiere Docker accesible e imagen de MySQL disponible. |
| Compilación sin resolver por red ni ejecutar pruebas | `.\mvnw.cmd -o -DskipTests compile` en PowerShell | Comprobación parcial para una fase autorizada. El wrapper debe estar ya disponible, incluso con `-o`. Los artefactos deben estar en caché. |

La fase 00 registró evidencia documental. Consulta la [bitácora](harness/build-log.md) para saber cuáles comprobaciones se ejecutaron y qué quedó pendiente.
