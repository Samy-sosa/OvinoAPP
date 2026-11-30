# Planificación y cierre

## Preparar un incremento

1. Inspecciona el estado de Git y las instrucciones aplicables. Describe el resultado esperado, el cambio autorizado, las exclusiones y los artefactos afectados.
2. Vincula los [requisitos y criterios](docs/requirements/README.md) y divide el trabajo en incrementos verificables. Por incremento, registra dependencias, evidencia esperada y el control que la obtendrá.
3. Identifica impactos en datos existentes, clientes desplegados, límites de confianza y sincronización. Define compatibilidad, orden de despliegue y recuperación cuando apliquen. Envía decisiones críticas a [aprobación humana](SECURITY.md).
4. Ejecuta el [flujo de revisión](harness/code_review/README.md). En el [registro de fase](harness/context/README.md) deja el estado y la siguiente acción. En el [historial](harness/build-log.md) registra lo observado por criterio y control.

## Fase 00 · Alcance aprobado por el encargo

| Incremento | Entregable | Criterios |
| --- | --- | --- |
| Inventario | Estado inicial y requisitos de la fase | F00-02 |
| Diseño documental | Políticas, alcance de producto, arquitectura, ADR y guías especializadas | F00-01, F00-03, F00-04 |
| Cierre | Revisión del conjunto, alcance Git, evidencias y pendientes | F00-05, F00-06 |

## Fase 01 · Propuesta de preparación técnica

Este plan queda pendiente de autorización. Sus evidencias se producirán en la fase 01.

| Incremento propuesto | Evidencia de salida |
| --- | --- |
| Reproducibilidad del backend | Registrar versiones realmente ejecutadas, disponibilidad de Docker/Compose, caché o requisitos de red y resultado de la prueba de arranque con MySQL de prueba. Contrastar la imagen de Compose y Testcontainers con MySQL 8.4 LTS y documentar los cambios necesarios. |
| Primer perímetro | Validar con producto la relación organización–tenant–rancho y un primer flujo acotado. Proponer contrato, datos mínimos y pruebas de acceso permitido, denegación cruzada y ausencia de efectos. Obtener decisión sobre identidad, membresía y autorización en [ADR-0002](docs/adr/0002-identidad-y-tenancy.md). |
| Módulos y primer flujo offline | Verificar compatibilidad Spring Boot–Spring Modulith con fuentes oficiales y una comprobación reproducible autorizada. Seleccionar con producto un flujo offline y acordar revocación, conflictos y repetición en [ADR-0003](docs/adr/0003-sincronizacion-offline.md). |
| Preparar el siguiente incremento | Acordar la mínima línea de CI y los controles obligatorios. Entregar resultados, brechas, decisiones y criterios de entrada para la primera implementación. |
