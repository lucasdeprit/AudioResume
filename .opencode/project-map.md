# audio_resume Project Map

## Monorepo Layout

- `lib/`: composition root (bootstrap, router, global DI, config, theme wiring).
- `packages/core/`: generic contracts and primitives (`Result`, `Failure`, `UseCase`, `Repository`, `NetworkClient`).
- `packages/ui_components/`: design tokens, theme, primitive reusable widgets.
- `packages/components/`: higher-level reusable UI blocks composed from `ui_components`.
- `packages/repositories/`: business-specific repository contracts and concrete data implementations.
- `packages/local_ai/`: local AI facade, model management, and platform adapters.
- `packages/audio/`: recording, permissions, waveform, and audio models.
- `packages/storage/`: local persistence (DB/preferences/secure/file storage).
- `packages/features/*`: modular product features (`recorder`, `transcription`, `summarizer`, `notes`, `email_drafts`).

## Dependency Boundaries

- `lib` must stay minimal and contain no business logic.
- `core` should avoid Flutter dependencies unless strictly necessary.
- `features` depend on contracts and presentation packages, not infra engines.
- `features` may depend on: `core`, `repositories` contracts, `components`, `ui_components`.
- `features` must not directly depend on: `dio`, `sqlite`, `whisper`, `llama`, `local_ai`, `storage` internals.

## Feature Flow (MVP)

- User records audio in `recorder` feature.
- `audio` package captures and stores local audio file.
- `transcription` feature calls `TranscriptionRepository`.
- Repository implementation uses `local_ai` for local transcription.
- `summarizer` feature requests summary generation.
- Result is persisted through `storage` and exposed in `notes`.
- `email_drafts` feature creates editable draft output.

## Public Entry Points

- `lib/main.dart`: app startup.
- `lib/src/bootstrap/bootstrap.dart`: init and global providers setup.
- `lib/src/router/app_router.dart`: route composition from feature route exports.
- `packages/*/lib/<package>.dart`: controlled public exports per package.

## Key Technical Standards

- Monorepo tooling: `melos`, Pub workspaces, `fvm`.
- State/DI: `flutter_riverpod` (+ generator/lints).
- Navigation: `go_router` with modular route registration.
- Persistence: `drift`, `shared_preferences`, `flutter_secure_storage`.
- Audio: `record`, `permission_handler`.
- Local AI: Whisper-first architecture via `local_ai` facade.
