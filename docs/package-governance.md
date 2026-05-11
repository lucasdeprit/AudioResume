# Package Governance (Product Surface Strategy)

## Purpose

Define when we create a package and what belongs in each package after moving away from strict "one feature = one package".

## Core decision

- Package by **product surface** (navigable section), not by isolated feature capability.
- `globalposition` is an **organizational namespace**, not a technical layer.
- Initial grouped package: `packages/features/globalposition/home`.

## When to create a new package

Create a package when all of these are true at a high level:

1. There is a clearly separate product surface (new navigable area/section).
2. The surface has its own flow/state/use-cases.
3. Keeping it inside an existing surface package would blur ownership boundaries.

## When NOT to create a new package

Do **not** create a new package when:

- The work is only a subsection inside an existing surface (for now, inside `globalposition/home`).
- The change is a reusable visual primitive (belongs in `ui_components`).
- The change is a reusable composed block across surfaces (belongs in `components`).
- The change is app wiring, bootstrap, router, or global DI (belongs in app root `lib`).

## What goes in each package type

### `packages/features/globalposition/home`

- Main-screen surface logic and presentation for Home.
- Home-specific state and use-cases.
- Home section composition and interactions.

### `packages/ui_components`

- Visual primitives and theme tokens.
- No business logic.

### `packages/components`

- Reusable composed blocks shared by multiple surfaces.
- No surface-specific business decisions.

### `packages/repositories`

- Business-specific repository contracts/interfaces.
- No concrete infra engines.

### App root (`lib`)

- Bootstrap, global DI, router, config.
- Must not contain business logic.

## Dependency boundaries (unchanged)

Feature packages may depend on:

- `core`
- `repositories` contracts
- `components`
- `ui_components`

Feature packages must **not** depend directly on concrete infra internals/engines.

## Anti-patterns

- Creating micro-packages for each small subsection.
- Putting feature business logic in app root.
- Coupling feature packages directly to infra engines.
