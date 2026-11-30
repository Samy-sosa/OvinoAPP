# Revisión y controles de calidad

## Revisar el cambio

1. Lee el diff real, criterios y ADR. Verifica el punto de entrada normal, permisos por tenant y recurso, propietarios de datos, compatibilidad y efectos en rechazo, fallo, reintentos, desconexión o reinicio según aplique.
2. Revisa el modelo de amenazas, exposición de secretos y datos, cambios en permisos y límites externos. Cada hallazgo indica severidad, archivo o artefacto, impacto observable y sugerencia de comprobación o corrección.
3. Para cada control, registra alcance, método, condición de aprobación, resultado y evidencia junto con el snapshot o revisión. Marca el control como aprobado, fallido, bloqueado o no aplicable, con motivo. Un control obligatorio sin aprobación bloquea la aceptación. Registra un eventual permiso de excepción con aprobador, alcance, motivo y seguimiento.

## Seleccionar los controles

La evidencia se obtiene en el nivel más acotado que demuestre el criterio. Los controles técnicos se activan cuando cambian sus superficies. Los comandos se verifican con el checkout y el entorno, según el [README](../../README.md).

| Control | Aplicabilidad y condición de aprobación |
| --- | --- |
| Alcance y trazabilidad | Todo cambio. Git, archivos y requisitos confirman el alcance autorizado. Enlaces válidos y evidencia por cada criterio. |
| Backend y arquitectura | Cambios de backend. Pruebas unitarias o de integración relevantes pasan. Para cambios de límites de módulo, comprueba dependencias permitidas y ausencia de ciclos con la verificación adoptada. |
| Seguridad y privacidad | Superficies nuevas o modificadas. Revisión de amenazas y controles aplicables con evidencia. Para tenant y recurso, prueba acceso permitido y denegado con dos tenants, roles distintos y estado posterior. |
| Datos y migraciones | Cambios de persistencia. Instalación limpia, actualización con datos sintéticos y comprobación de integridad y recuperación acordada. |
| Móvil y sincronización | Cambios de app u offline. Análisis y pruebas de Dart o Flutter según alcance. Demuestra aislamiento local, persistencia tras reinicio, reautorización, conflictos y repetición sin efecto duplicado cuando apliquen. |
| Integraciones, CI y aprobación | Cambios de integraciones o automatización. Comprueba permisos y secretos, observa resultados de jobs relevantes y enlaza aprobación de toda operación crítica aplicable. |

Registra el comando y su resultado, o la inspección y su evidencia, en la [bitácora](../build-log.md).
