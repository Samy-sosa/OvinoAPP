# Roadmap de OvinoAPP

OvinoAPP es el nombre técnico. OviGestión es el nombre comercial propuesto. La secuencia organiza dependencias y cada fase requiere alcance autorizado. Las fechas y prioridades comerciales se acuerdan con producto. El [plan](PLANS.md) define el método de trabajo y los criterios de cierre.

| Fase | Alcance | Resultado o condición de avance |
| --- | --- | --- |
| 00 · Engineering Harness | Instrucciones, requisitos iniciales, arquitectura, seguridad y método de entrega | Evidencia documental y criterios de fase 00 registrados |
| 00.1 · Estabilización y revisión | Revisión Git, documentación coherente, excepción puntual de compilación y deuda técnica | Diff documental verificado y conservación del historial autorizada |
| 01 · Skills, subagentes y herramientas MCP | Catálogo de roles, permisos, delegación y herramientas | Alcance aprobado y prueba reproducible de solo lectura |
| 02 · Arquitectura, modelo de amenazas y línea base reproducible | Stack, módulos, estructura del monorepositorio, persistencia de prueba y CI | Línea base reproducida y modelo de amenazas revisado |
| [02.1 · DevSecOps y línea base reproducible](PLANS.md#fase-021--devsecops-y-línea-base-reproducible) | Verificación del entorno y de MCP, arranque de prueba, CI y revisión de amenazas de entrega | Criterios F021 y controles obligatorios verificados antes de avanzar |
| 03 · Identidad, autenticación y multi-tenancy | Identidad, membresía, autorización por recurso y perímetro organización–tenant–rancho | ADR de identidad y aislamiento aprobado, con pruebas de acceso permitido y cruzado denegado |
| 04 · Ranchos, persistencia e inventario | Organizaciones, ranchos, trabajadores, inventario e identificación | Contratos, persistencia y primer flujo de inventario verificados |
| 05 · Flutter y sincronización offline-first | Cliente Flutter, datos locales y sincronización bidireccional | ADR de sincronización aprobado y flujo acotado probado con desconexión, reintentos y revocación |
| 06 · Reproducción y pie de cría | Genealogía, empadre, gestación, partos y destetes | Reglas y evidencias acordadas con producto |
| 07 · Engorda y nutrición | Pesajes, conversión alimenticia, balanceo de dietas, costos y rentabilidad | Unidades, fórmulas y datos de entrada validados |
| 08 · Sanidad animal | Sanidad, FAMACHA, vacunación y tratamientos | Procesos y fuentes aprobados por los responsables del dominio |
| 09 · Alertas, notificaciones y analítica | Avisos, destinatarios, canales e indicadores operativos | Eventos, permisos y métricas validados |
| 10 · Inteligencia artificial | Asistente de IA especializado en ovinos | Evaluación de seguridad y privacidad, fuentes y límites veterinarios aprobados |
| 11 · Comunidad y marketplace | Comunidad, reputación y marketplace verificado | Políticas de confianza y verificación acordadas |
| 12 · Genética y precios regionales | Proyecciones genéticas e indicadores regionales de precios | Fuentes autorizadas y metodología validada |
| 13 · Auditoría integral y producción | Evidencias de seguridad, privacidad, operación y recuperación | Controles requeridos satisfechos y aprobación humana de producción |

El [mapa del dominio](docs/domain/README.md) detalla las capacidades y sus definiciones abiertas. La [política de seguridad](SECURITY.md) aplica a toda la secuencia.
