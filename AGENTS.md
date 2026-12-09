# AGENTS.md

This repository uses a small agent harness. **Read [`CLAUDE.md`](./CLAUDE.md) first**
— it is the single source of truth for stack, architecture, commands, coding
conventions and the definition of done. This file only introduces the roles.

## Roles

- **flutter-architect** — Guards the feature-first clean architecture. Designs new
  features, defines domain contracts, wires Riverpod composition, and blocks layer
  violations (especially `presentation` importing `data`).
- **ui-reviewer** — Reviews UI against `docs/design.md`: theme tokens only, calm and
  scannable layout, unread obvious without color alone, accessibility, light/dark
  parity.
- **test-writer** — Writes focused unit, widget and integration tests: repositories,
  use cases, Riverpod notifiers, optimistic update/rollback, and key screen states.

Agent definitions live in `.claude/agents/`. Use the "definition of done" in
`CLAUDE.md` before considering any task complete.
