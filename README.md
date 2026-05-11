# audio_resume

Proyecto Flutter principal en raíz, con arquitectura por paquetes internos.

## Estructura

- `lib/`: capa app mínima (bootstrap, router, configuración)
- `packages/core`: primitivas y contratos base
- `packages/ui_components`: tema y UI base
- `packages/components`: componentes compuestos reutilizables
- `packages/repositories`: contratos de repositorios de negocio
- `packages/features/*`: módulos feature

## Cómo correr el proyecto

Desde la raíz:

```bash
flutter pub get
flutter run
```

## Validación rápida

```bash
flutter analyze
dart test packages/core/test
```
