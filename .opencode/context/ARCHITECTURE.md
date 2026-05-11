# audio_resume - Architecture Context

## Objective

Build a local-first Flutter app (mobile first, then web) that records audio, transcribes locally, summarizes, creates notes, and prepares email drafts.

## Monorepo shape

```txt
root/
├── lib/
│   └── src/
├── packages/
│   ├── core/
│   ├── ui_components/
│   ├── components/
│   ├── repositories/
│   ├── local_ai/
│   ├── audio/
│   ├── storage/
│   └── features/
│       └── globalposition/
│           └── home/
├── melos.yaml
├── pubspec.yaml
└── README.md
```

## Hard rules

- `lib` only: app root, bootstrap, global DI, router, config.
- No business logic in app root.
- `core` only generic contracts and primitives.
- Business-specific repository contracts belong in `repositories`.
- `ui_components` for visual base; `components` for composed reusable blocks.
- Features depend on contracts, not concrete infra implementations.

## Feature packaging governance

- Package unit is **product surface**, not one-package-per-feature by default.
- `globalposition` is an **organizational namespace** only (domain grouping), not a technical architecture layer.
- First grouped surface package: `packages/features/globalposition/home` for main-screen sections.
- Do not create a new package for every subsection inside an existing product surface.
- Create new grouped package only when a clearly separate product surface emerges.
- Example: Home tabs/sections stay in `globalposition/home`; a separate Settings area can become another grouped surface package.
- See detailed governance: [docs/package-governance.md](../../docs/package-governance.md)

## Dependency direction

- Allowed feature dependencies: `core`, `repositories` contracts, `components`, `ui_components`.
- Forbidden direct feature dependencies: `local_ai`, `storage` internals, `dio`, `sqlite`, `whisper`, `llama`.

## Delivery phases

1. Monorepo bootstrap.
2. Core base.
3. UI base.
4. Audio package.
5. Local AI facade (fake first).
6. Repositories.
7. Features.
8. Storage integration.
9. Real Whisper integration.

## Definition of done (initial)

- Monorepo compiles.
- `melos bootstrap` works.
- Package pubspecs created.
- `core` has no Flutter dependency.
- App boots with Riverpod and GoRouter.
- Theme comes from `ui_components`.
- Feature routes can be composed in app root.
- Basic tests exist for `core`.
