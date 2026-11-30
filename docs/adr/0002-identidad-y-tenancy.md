# ADR-0002 · Identidad, membresía y aislamiento

**Estado.** Propuesto. Requiere revisión y aprobación humana.

**Contexto.** El encargo exige aislamiento estricto y autorización por recurso. Spring Security y OAuth2 Resource Server están declarados en el POM. El modelo organización–tenant–rancho, el proveedor de identidad y la estrategia física de aislamiento están por acordar.

**Opciones.** Comparar una base compartida con claves y consultas de tenant frente a una base por tenant. La primera reduce multiplicidad de operaciones y exige controles sistemáticos de alcance. La segunda refuerza la separación física y aumenta aprovisionamiento y migraciones. Comparar el uso de membresía persistida con atributos confiables del proveedor según su revocación, vigencia y consistencia.

**Invariantes y decisión pendiente.** Mantener la autorización en el servidor, con identidad autenticada, membresía verificada y acceso por recurso. Acordar fuente de membresías, roles, estrategia de almacenamiento, emisor y audiencia, revocación y respuestas de rechazo. La elección se registrará con alcance, consecuencias y aprobación.

**Verificación pendiente.** Validar con producto el perímetro. Probar BASE-01 en API y persistencia, incluido un caso de membresía revocada. Véanse [requisitos](../requirements/README.md) y [seguridad](../../SECURITY.md).
