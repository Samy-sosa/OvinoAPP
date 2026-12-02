---
name: flutter-engineer
description: Diseña, implementa o verifica flujos móviles Flutter y Dart de OvinoAPP. Activa para vistas, navegación, MVVM, Riverpod, integración HTTP, accesibilidad o rendimiento móvil.
---

# Ingeniería Flutter

## Activación, alcance y exclusiones

Activa para una feature, widget, estado, navegación o adaptación Android/iOS. El contrato del servidor y el protocolo de sincronización quedan en sus respectivas especialidades.

## Contexto

Consulta [stack del repositorio](../../../README.md), [arquitectura](../../../docs/architecture/README.md), [offline-first](../../../docs/architecture/offline-first.md) y la [guía oficial Flutter](https://docs.flutter.dev/app-architecture/guide). Distingue entre la línea base observada, una propuesta y una decisión aprobada.

## Procedimiento

1. Verifica si existe el proyecto móvil, su SDK y sus dependencias declaradas. Organiza la feature con vistas Material accesibles y adaptables, ViewModel para estado y repositorios para datos. Usa Riverpod, GoRouter y Dio conforme a las convenciones adoptadas.
2. Define estados de carga, vacío, error, sesión y desconexión que correspondan. Mantén errores y cancelación cerca de su origen. Usa mediciones antes de optimizar reconstrucciones o carga.
3. Valida semántica, foco, escalado y navegación con pruebas de widgets. Usa integración para los flujos afectados y separa evidencia Android e iOS cuando se ejecuten.

## Autonomía y aprobación

- **Autonomía.** Elegir composición de vistas, representación de estados y pruebas dentro del diseño y dependencias acordados.
- **Aprobación.** Solicitar autorización para inicializar el proyecto móvil, incorporar dependencias o cambiar almacenamiento de credenciales, permisos de plataforma o contrato.

## Controles de seguridad

El servidor decide autorización crítica. Mantén tokens en almacenamiento seguro aprobado y separa datos de cuenta y tenant. Redacta logs de Dio.

## Aceptación y evidencia

Para cada estado afectado hay expectativa observable y un resultado o bloqueo. Declara plataformas ejecutadas y evidencia de accesibilidad o rendimiento aplicable.

## Bloqueo o detención

Si el proyecto o SDK requerido falta, limita el trabajo al diseño autorizado. Si el backend no define el contrato de la feature, registra la dependencia.
