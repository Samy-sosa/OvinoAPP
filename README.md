# OvinoAPP

OviGestión es el nombre comercial propuesto para OvinoAPP.

Plataforma SaaS en desarrollo para la gestión de ganado ovino. La fase 00 establece la documentación y el método de trabajo. El checkout observado contiene el arranque de Spring Boot y pruebas iniciales de contexto.

Repositorio oficial en GitHub. [Samy-sosa/OvinoAPP](https://github.com/Samy-sosa/OvinoAPP)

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
| Observado en el entorno local | Java 21.0.12.1, Maven Wrapper 3.10.2, instalación Flutter con metadatos 3.47.1 y Dart 3.13.1. Fuera del sandbox se verificaron Docker Engine 29.8.0, Compose 5.5.1 y el arranque de MySQL con Testcontainers. |
| Declarado en el checkout | [POM](pom.xml) con Spring Boot 4.0.10, Actuator, Security, OAuth2 Resource Server, JPA, Flyway y Testcontainers. [Compose](compose.yaml) y [Testcontainers](src/test/java/com/example/ovinoapp/TestcontainersConfiguration.java) fijan el mismo digest de MySQL 8.4.13.1 LTS. [GitHub Actions](.github/workflows) define la compilación, las pruebas y los escaneos. |
| Pendiente de comprobar o incorporar | Publicación del puerto de MySQL de desarrollo mediante Compose, resultados de CI, integración de Spring Modulith, primeras migraciones Flyway y aplicación Flutter. Las decisiones y controles de esta fase están en la [guía de compilación](harness/build/README.md). |

## Comandos desde la raíz

| Acción | Comando | Alcance y prerrequisitos |
| --- | --- | --- |
| Inspección documental | `git status --porcelain=v1 --untracked-files=all` | Ejecutado en fase 00. Muestra cambios visibles para Git. |
| Comprobación del diff | `git diff --check` y `git diff --cached --check` | Usar junto con una inspección explícita de archivos nuevos sin seguimiento. |
| Verificación backend | `sh ./mvnw verify` o `.\mvnw.cmd verify` en PowerShell | Para una fase autorizada. Requiere Java 21, distribución Maven del wrapper y artefactos disponibles en caché o descarga autorizada. La prueba de contexto usa Testcontainers y requiere Docker accesible e imagen de MySQL disponible. |
| Compilación sin resolver por red ni ejecutar pruebas | `.\mvnw.cmd -o -DskipTests compile` en PowerShell | Comprobación parcial para una fase autorizada. El wrapper debe estar ya disponible, incluso con `-o`. Los artefactos deben estar en caché. |
| MySQL local | `docker compose config --quiet` y `docker compose up -d mysql` | Requiere Docker Engine 28 o posterior y Compose. Copia [.env.example](.env.example) a `.env` y asigna dos contraseñas locales distintas. El puerto se publica en `127.0.0.1`. |

La fase 00 registró evidencia documental. Consulta la [bitácora](harness/build-log.md) para saber cuáles comprobaciones se ejecutaron y qué quedó pendiente.
