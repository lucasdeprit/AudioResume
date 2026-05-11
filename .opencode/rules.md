# OpenCode Rules - audio_resume

## Architecture boundaries (mandatory)

- Keep `lib/` app root minimal: root app, bootstrap, router, global DI, config.
- Do not put business logic in `lib/` app root.
- `core` contains only generic abstractions and primitives; avoid Flutter dependency in `core`.
- Business-specific repository contracts belong to `packages/repositories`.
- Features must depend on contracts, not concrete infrastructure implementations.
- Do not import `local_ai`, `storage`, `dio`, `sqlite`, or model engine details directly from feature packages.

## Delivery workflow

- Work in small, phase-based changes.
- Follow implementation phases in `ARCHITECTURE.md` (bootstrap -> core -> ui -> audio -> local_ai -> repositories -> features -> storage -> real ai).
- Prefer one architectural step per iteration.
- Keep changes reviewable and with clear package ownership.

## Human-in-the-loop (mandatory)

- Always stop after each phase with:
  - a concise summary
  - explicit questions for the user
- Never start implementation without explicit user approval.
- If user asks for planning changes, iterate on plan and ask approval again.
- After implementation, summarize outcomes and ask what to adjust before review.
- Run reviewer stage only after user confirmation.
- Close feature only with explicit user confirmation.
- Any workflow file under `.opencode/workflows/*.md` must include explicit HITL phase gates (summary + questions + approval checkpoint per phase).

## Quality bar

- Add or update tests for each meaningful package-level change.
- Prioritize tests in order: `core`, `repositories`, `storage`, `audio`, `features`, `ui`.
- Keep package public exports controlled via each package main library file.
- Avoid cross-package imports from `src/`.

## Safe operations

- Never push to main directly.
- Never merge PRs automatically.
- Never store secrets or raw environment values in memory, docs, or code.
- Flag destructive operations before execution.

## Engram memory policy

- Save memory after architecture decisions, bug fixes, and non-obvious discoveries.
- Use stable topic keys for ongoing topics:
  - `architecture/monorepo`
  - `architecture/package-boundaries`
  - `architecture/di-navigation`
  - `implementation/bootstrap-phase`
  - `quality/testing-strategy`

## Lessons learned (Engram, lightweight)

- Capture only high-signal lessons (no noise).
- Lessons are optional, not mandatory. If there is no meaningful lesson, do not save one.
- Save a lesson only when one of these happens:
  1. avoidable mistake or regression was detected
  2. user preference changed implementation direction
  3. non-obvious workflow/process improvement was discovered
- Strict limit: maximum 1 lesson per fully completed implementation.
- Keep each lesson concise and reusable using:
  - **What happened**
  - **Impact**
  - **How we prevent it next time**
- Prefer topic keys:
  - `lessons/user-preferences`
  - `lessons/workflow-gotchas`
  - `lessons/implementation-mistakes`
- Do not save trivial execution logs as lessons.
