# Compilación y comprobaciones

Los comandos, directorio de trabajo y prerrequisitos están en el [README raíz](../../README.md). Aplica los [controles de revisión](../code_review/README.md) y registra la ejecución en la [bitácora](../build-log.md).

## Línea base de la fase 02.1

| Componente | Versión declarada y alcance |
| --- | --- |
| Spring Boot y Actuator | 4.0.10. Actuator expone únicamente `GET /actuator/health` con el estado agregado. La IT comprueba el JSON exacto, el catálogo de endpoints web y la ausencia de rutas para componentes y sondas. El descubrimiento y la exposición por JMX están deshabilitados. |
| Spring Security | 7.0.9 gestionada por Boot. Se conservan Security y OAuth2 Resource Server para el trabajo de identidad sujeto al [ADR-0002](../../docs/adr/0002-identidad-y-tenancy.md). |
| Flyway | 11.14.1 gestionada por Boot con soporte MySQL. Las primeras migraciones quedan pendientes de la fase de persistencia. |
| Spring Modulith | Candidato 2.0.10, con adopción y verificación de los módulos pendientes según [ADR-0001](../../docs/adr/0001-monolito-modular.md). |
| Pruebas y cobertura | Surefire y Failsafe 3.5.6 gestionados por Boot, Testcontainers 2.0.5 y JaCoCo 0.8.16. Actualmente hay una prueba de integración y cero pruebas unitarias. Tras `verify`, comprueba `target/failsafe-reports/` y `target/site/jacoco/`. |

La API REST mantiene `spring.jpa.open-in-view=false`. Las consultas y la preparación de respuestas que dependen de JPA deben completarse dentro de la transacción del servicio.

Ejecuta Testcontainers en un entorno Docker aislado, como un runner efímero. El contenedor de prueba usa datos sintéticos y un puerto dinámico cuya interfaz depende del daemon. El loopback de Compose se aplica al MySQL de desarrollo. `MYSQL_ROOT_HOST=localhost` se aplica al crear la base por primera vez. Verifica las cuentas por separado si reutilizas datos inicializados anteriormente.

## Controles de CI

| Control | Entrada, condición y evidencia |
| --- | --- |
| Maven `verify` | Java 21 en Ubuntu 24.04. Un fallo de compilación, prueba o verificación de Failsafe falla el job. JaCoCo carece de umbral de cobertura en esta fase. CI publica solo contadores de pruebas y cobertura. Los informes completos siguen disponibles localmente tras `verify`. |
| Gitleaks 8.30.1 | Revisa el historial de Git y falla el job ante detecciones. La salida se redacta. |
| Semgrep 1.185.0 | Evalúa las [reglas locales](../../.semgrep.yml) para Java y Dart. Los hallazgos o errores de análisis fallan el job. CI publica los totales de hallazgos y errores. |
| Dependency-Check 13.0.0 | Se ejecuta en PR y en las demás activaciones del workflow. Falla ante CVSS ≥ 7 o error del escáner. Requiere acceso a NVD, cuya descarga inicial puede superar 20 minutos. El análisis actual excluye dependencias de prueba y plugins de Maven. CI publica totales de dependencias y hallazgos. |
| Trivy 0.76.2 | Escanea la variante Linux amd64 de la imagen MySQL de Compose. Los niveles `HIGH` y `CRITICAL` fallan el job. CI publica sus totales con siete días de retención, igual que los demás resúmenes. |

Las condiciones de los jobs y las reglas de protección de rama se verifican por separado. Consulta la [bitácora](../build-log.md) para conocer los resultados observados.

## Verificaciones preparadas para 02.1

- **Compose.** En un Docker autorizado, usa dos contraseñas locales sintéticas en el `.env` ignorado y un puerto libre en `OVINO_MYSQL_PORT`. Ejecuta `docker compose -p ovinoapp-prepush config --quiet`, `docker compose -p ovinoapp-prepush up -d mysql` y `docker compose -p ovinoapp-prepush port mysql 3306`. Espera `127.0.0.1:<puerto>` y conserva solo la salida de `port`. Después de la comprobación, detén el proyecto de prueba con `docker compose -p ovinoapp-prepush down`.
- **Gitleaks.** Usa la [imagen oficial v8.30.1 fijada en CI](../../.github/workflows/ci.yml). Comprueba primero que está en caché con `docker image inspect` y solicita aprobación si hay que descargarla. Usa `docker run --pull=never --rm --network none` con el repositorio montado en `/repo` en solo lectura. Pasa `dir --redact=100 --no-banner /repo` para el árbol y `git --log-opts='--all --full-history -m' --redact=100 --no-banner /repo` para el historial, con el ajuste acotado de `safe.directory=/repo` que usa CI. Registra para cada modo el código de salida y los hallazgos redactados. [Manual oficial](https://github.com/gitleaks/gitleaks/tree/v8.30.1#commands)
