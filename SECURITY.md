# Política de seguridad y privacidad

## Diseño y cambios críticos

Aplica Security by Design y Privacy by Design desde los requisitos. Delimita activos, flujos y confianza, minimiza la recolección y exposición, y define finalidad, acceso, retención y eliminación por categoría de datos. Usa datos sintéticos y evidencia redactada en pruebas, registros y revisiones. Establece mínimo privilegio para usuarios, servicios, bases de datos y CI.

El servidor deriva el contexto del tenant de la identidad autenticada y la membresía comprobada. Autoriza cada acción sobre el recurso y aplica el alcance de tenant en el acceso a datos. Incluye operaciones individuales, lotes, tareas de fondo, cachés, exportaciones y sincronización cuando existan.

Obtén aprobación explícita de una persona responsable antes de cambiar el aislamiento, la política de autenticación o autorización, migraciones destructivas o con pérdida de datos, la política de conflictos con riesgo de pérdida, límites de confianza con terceros y acceso, despliegue o controles de producción. Registra decisión, alcance, riesgos, evidencia, aprobador y fecha en el ADR o la tarea. Un documento propuesto deja abierta la aprobación de su ejecución.

## Secretos e incidentes

Mantén secretos fuera del repositorio, cliente móvil, prompts, logs y artefactos. En cada entorno, emplea el mecanismo de custodia autorizado y limita el acceso por identidad y finalidad. Ante una exposición, informa al responsable designado por un canal privado autorizado, comparte únicamente evidencia redactada y coordina contención, rotación y revisión del impacto sobre tenants. La persona y el canal de seguridad deben confirmarse antes de publicar un procedimiento de reporte externo.

## Verificación

Mantén un [modelo de amenazas](docs/security/modelo-de-amenazas.md) ligado a requisitos y pruebas, y revisa los [límites del asistente de IA](docs/security/ia.md) antes de introducir datos o herramientas externas. Usa ASVS 5.0.0 para backend, OWASP API Security Top 10 edición 2023 para riesgos de API y MASVS para móvil. Registra versión, identificador de control, aplicabilidad y evidencia antes de declarar un control verificado. [OWASP ASVS](https://asvs.owasp.org/) · [OWASP API Security](https://api-security.owasp.org/editions/2023/en/0x11-t10/) · [OWASP MASVS](https://mas.owasp.org/MASVS/)
