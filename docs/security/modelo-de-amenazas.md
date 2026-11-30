# Modelo inicial de amenazas

Evaluación documental del diseño propuesto. Revisa el modelo al introducir identidad, datos de otro tenant, operaciones privilegiadas, conectores, cambios de sincronización o nuevos límites de confianza. Usa STRIDE para recorrer cada flujo. Los responsables de seguimiento se expresan por función y requieren asignación antes de ejecutar controles.

## Activos, actores y fronteras

- Identidad, credenciales y membresías. Actores previstos incluyen miembros autorizados, usuarios sin membresía, dispositivos compartidos o perdidos y servicios.
- Datos de organizaciones, trabajadores y ejemplares, proyecciones y colas locales, bitácoras y secretos. Las fronteras previstas son dispositivo–API, API–identidad, módulos–persistencia y backend–terceros. Los cambios de cuenta o tenant delimitan también la proyección local.
- Entradas por evaluar al diseñar cada superficie incluyen token, selección de tenant, consultas y mutaciones por ID, cargas de sincronización, datos devueltos por proveedores y contenido para IA.

## Amenazas y comprobación propuesta

| ID | Escenario, impacto y plausibilidad | Mitigación y evidencia propuesta | Responsable y riesgo residual |
| --- | --- | --- | --- |
| TH-01 | Acceso a recursos ajenos. Impacto alto por exposición o alteración. Plausibilidad alta en superficies que reciben IDs o procesan lotes. | Aplicar membresía y autorización por recurso. Verificar lecturas y escrituras con dos tenants, incluidos resultados y estado de datos. OWASP API1, API3 y API5:2023. | Backend y seguridad. Pendiente de probar cada superficie, incluidas tareas de fondo. |
| TH-02 | Datos locales accesibles tras cambiar de usuario o tenant, perder un dispositivo o revocar permisos. Impacto alto. Plausible por uso offline y copias retenidas. | Aislar almacenamiento, proteger credenciales y acordar la retención y revocación offline. Probar cambio de sesión, cachés y reconexión. MASVS-STORAGE-1 y MASVS-AUTH-1 como referencias iniciales. | Móvil y seguridad. Sigue abierto el riesgo fuera de línea hasta acordar ventana y tratamiento local. |
| TH-03 | Mensajes repetidos o desordenados alteran el estado. Impacto alto por pérdida o duplicación de registros. Plausibilidad alta bajo conectividad intermitente. | Deduplicación y confirmación atómica según el diseño de sincronización. Probar pérdida de respuesta, reinicio, repetición y conflicto. | Backend y móvil. Pendiente la política por clase de operación. |
| TH-04 | Exposición de datos sensibles en telemetría, registros, respaldos o proveedores. Impacto alto por pérdida de privacidad. Plausible al ampliar integraciones. | Clasificar y minimizar datos, usar secretos custodiados y redactar evidencia. Revisar campos enviados y probar filtrado con datos sintéticos. | Seguridad y responsable de datos. Pendientes retención, inventario de transferencias y aprobación. |
| TH-05 | Contenido para IA altera la salida o intenta inducir acceso o acciones impropias. Impacto alto si expone datos o influye en una decisión veterinaria. Plausible al admitir documentos y texto externo. | Aplicar [política de IA](ia.md) y verificar límites del servidor y de salida con casos sintéticos directos e indirectos. OWASP LLM01:2025. | Seguridad y responsable de IA. Pendiente validar mitigaciones antes de exponer la función. |

Los escenarios son hipótesis de diseño. Vincula cada uno al requisito, ADR, prueba y versión del control aplicable al planear su implementación. Registra controles de autenticación, autorización, protección de datos y registros contra la edición ASVS indicada en [SECURITY](../../SECURITY.md). El riesgo residual sólo se acepta con evidencia, responsable y aprobación cuando corresponda.
