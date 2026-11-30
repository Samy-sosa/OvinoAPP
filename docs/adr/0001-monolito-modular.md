# ADR-0001 · Monolito modular

**Estado.** Estilo establecido por el encargo de fase 00. Herramienta de verificación pendiente.

**Contexto.** El backend inicial es una aplicación Spring Boot. El producto abarca varias capacidades y requiere límites explícitos sin multiplicar despliegues.

**Opciones.** Un monolito organizado sólo por capas simplifica el inicio y deja implícitas las fronteras de negocio. El monolito modular conserva un despliegue e introduce contratos y propiedad verificables. Servicios separados aportarían despliegue independiente con más coordinación operativa.

**Decisión y consecuencias.** Usar monolito modular con APIs de módulo, propiedad de datos y dependencias acíclicas. Cada nuevo límite requiere acordar su responsabilidad y contrato. Evaluar Spring Modulith tras comprobar su compatibilidad con Java 21 y Spring Boot 4.0.10.

**Verificación pendiente.** Documentar versiones compatibles y ejecutar una comprobación reproducible de dependencias y ciclos cuando exista una estructura modular. Véanse [arquitectura](../architecture/README.md) y [plan de fase 01](../../PLANS.md).
