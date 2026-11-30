# Objetivos de OvinoAPP

OvinoAPP (OviGestión) será un SaaS multi-tenant para la gestión de ganado ovino. El [mapa del dominio](docs/domain/README.md) recoge las capacidades previstas y las preguntas que requieren validación con el responsable del producto.

## Resultados de ingeniería

- Evolucionar el producto como monolito modular, con propiedad explícita de datos y dependencias verificables.
- Proteger los datos de cada organización mediante autorización por recurso, mínimo privilegio y controles de privacidad desde el diseño.
- Permitir trabajo sin conexión en los flujos seleccionados y recuperar la sincronización sin duplicar efectos ni perder cambios silenciosamente.
- Entregar incrementos verificables, con requisitos trazables, revisiones de código y seguridad y decisiones críticas aprobadas por una persona.

El alcance de cada etapa se acuerda en el [plan](PLANS.md). Las capacidades del [roadmap](ROADMAP.md) expresan intención de producto. Sus reglas de negocio se confirman antes de llevarlas a un incremento.
