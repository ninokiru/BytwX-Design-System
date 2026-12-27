# BytwX-Design-System

Design language and reusable UI layer for the BytwX Desktop Environment.

## Responsibility

- Design tokens: color, typography, spacing, radii, motion.
- QML primitives and reusable components (module URI `BytwX.<Area>`, e.g.
  `BytwX.Controls 1.0`).
- Theme engine: light/dark, accessibility standards.
- Icons and component state specification (hover/pressed/disabled/focus).

## Does NOT contain

- Shell logic, platform services, application business logic, packaging.
- Dependencies on any other BytwX repository (this is the leaf UI repo).

## Technology

- Qt 6 / QML. Build: CMake + Ninja. CI: GitHub Actions (`ci.yml`) with `qmllint`
  gate — see root `ARCHITECTURE.md` §5.

## Conventions

See root `ARCHITECTURE.md` §4. QML files PascalCase, 4-space indent. Module
versions: MAJOR bump only for breaking component API changes.
