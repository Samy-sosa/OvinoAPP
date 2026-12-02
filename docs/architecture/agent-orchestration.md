# Orquestación de agentes de OvinoAPP

El agente principal responde por el alcance, las decisiones de coordinación y la evidencia final. Usa los roles únicamente cuando su aporte compense el coste de coordinación. La tarea local sencilla puede resolverse en el hilo principal. Consulta [AGENTS.md](../../AGENTS.md), [plan](../../PLANS.md), [catálogo de skills](agent-skills.md) y [controles de revisión](../../harness/code_review/README.md).

## Protocolo

1. Recibe la tarea y registra el entregable esperado.
2. Consulta requisitos, ADR y alcance autorizado. Resuelve primero las dependencias que bloqueen trabajo útil.
3. Decide si delegar. Divide sólo entregables independientes y reserva recursos para integrar y verificar.
4. Pide a `architect` analizar los trabajos complejos que cambien límites, contratos, datos o decisiones de arquitectura.
5. Asigna a cada rol un objetivo, rutas de lectura, rutas de escritura, exclusiones, criterios de aceptación y evidencia esperada. Una ruta editable tiene un único responsable activo.
6. Los agentes de implementación ejecutan los cambios expresamente asignados. Mantén la coordinación y cualquier nueva delegación en el hilo principal.
7. `security_engineer` revisa de forma independiente los controles pertinentes y eleva hallazgos con evidencia y comprobación defensiva.
8. `qa_reviewer` contrasta resultados con criterios y reporta por separado pruebas ejecutadas, pendientes y bloqueadas.
9. El principal integra resultados y revisa el diff real, cambios concurrentes, conflictos, criterios y aprobaciones.
10. Entrega un informe basado en evidencia. Mantén la fase abierta si falta un control obligatorio o una decisión crítica.

## Configuración y permisos

[Configuración del proyecto](../../.codex/config.toml). Codex CLI 0.172.0 admite `agents.enabled` y `agents.max_concurrent_threads_per_session`. El límite configurado es de tres hilos delegados abiertos por sesión, excluido el principal. Las prioridades de skills son instrucciones, y los seis roles heredan el modelo y los permisos que aplique la sesión principal. [Referencia oficial](https://developers.openai.com/codex/config-reference) · [Esquema de 0.172.0](https://github.com/openai/codex/blob/rust-v0.172.0/codex-rs/core/config.schema.json)

La revisión de solo lectura es una obligación del encargo y del rol. Para imponerla técnicamente, selecciona solo lectura en la sesión de prueba antes de delegar. El sandbox y las aprobaciones heredadas controlan las operaciones privilegiadas. Las listas de rutas y la decisión de evitar delegación recursiva innecesaria son reglas de coordinación que el principal verifica. Aplica la política de [seguridad](../../SECURITY.md).

## Prueba de activación de fase 01.2

Abre una sesión nueva en la raíz de OvinoAPP con un cliente Codex que cargue los agentes de proyecto y con permisos de solo lectura. Conserva las políticas vigentes si el cliente omite la configuración de un proyecto sin confianza. Para probar, usa una sesión donde el cliente tenga permitido cargarla.

| Rol | Encargo de solo lectura | Evidencia mínima |
| --- | --- | --- |
| [architect](../../.codex/agents/architect.toml) | Revisar la [arquitectura](README.md) y sus límites | Ubicaciones, riesgos y decisiones abiertas |
| [security_engineer](../../.codex/agents/security_engineer.toml) | Revisar el [modelo de amenazas](../security/modelo-de-amenazas.md) | Hallazgos defensivos, controles aplicables y evidencia |
| [qa_reviewer](../../.codex/agents/qa_reviewer.toml) | Revisar los [criterios de aceptación](../requirements/README.md) | Trazabilidad, huecos y estado real de las pruebas |

Captura estado Git e índice antes y después. Registra identificador de hilo, rol real, resultado y archivos revisados. En CLI puedes consultar los hilos con `/subagents`. Da por superada la prueba cuando los tres roles personalizados produzcan resultados, el árbol y el índice coincidan con su captura previa y el registro distinga comprobaciones ejecutadas de propuestas. [Documentación oficial de subagentes](https://developers.openai.com/codex/subagents)

Estado de fase 01.2: validación estática aprobada con tomllib y contraste con el esquema de Codex CLI 0.172.0, la versión instalada. La prueba funcional queda pendiente porque la interfaz de delegación de esta sesión carece de un selector para los roles TOML del proyecto.
