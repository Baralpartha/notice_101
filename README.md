# Notice 101

A calm, bilingual (English / Bangla) student notice board built with Flutter. Unread
notices stand out without relying on color, tapping a notice expands it in place and
optimistically marks it read, and a failed save rolls back kindly with a retry
snackbar.

> **Status: foundation only.** Dependencies, architecture, theme, localization,
> routing, the agent harness and documentation are in place. Feature logic (fetch,
> filters, optimistic updates, persistence) is the next phase. See
> [`docs/requirements.md`](docs/requirements.md).

## Quick start

Requirements: Flutter stable (Dart 3). This project was set up on Flutter 3.41.4 /
Dart 3.11.1.

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

Useful commands:

```bash
flutter analyze                 # must be clean
dart format .                   # must be applied
flutter test
dart run build_runner watch --delete-conflicting-outputs
```

## Project structure

```text
lib/
  main.dart                     # bootstrap: localizations + ProviderScope
  app.dart                      # MaterialApp.router, themes, locale
  core/
    theme/                      # palette, ThemeData, spacing/radius/typography tokens
    router/                     # go_router (single "/" route)
    localization/               # supported locales + config
  features/notices/
    data/                       # datasources, freezed DTOs, repository impl
    domain/                     # freezed entities, repository interface
    presentation/               # Riverpod providers, screens
assets/translations/            # en.json, bn.json
docs/                           # brief, design, architecture, requirements, AI log
.claude/agents/                 # architecture, UI and test sub-agents
```

## Key decisions

- **Feature-first clean architecture.** `presentation` depends on `domain` only and
  never imports `data`. Dependencies are wired once in the composition root via
  Riverpod overrides.
- **Riverpod codegen.** Providers use `@riverpod` with generated part files; small,
  composable providers with derived unread count and filtering.
- **Design tokens.** Palette and semantic colors are centralized; spacing, radius and
  typography are `ThemeExtension`s. Widgets never hard-code colors, spacing or text.
- **Bilingual by default.** All user-facing text comes from `easy_localization`
  (`en.json` / `bn.json`); no hard-coded user strings.
- **Single screen, single route.** `go_router` exposes only `"/"`; notices expand in
  place rather than navigating to a detail screen.
- **Mock everything.** No real endpoints or keys; mock datasources and local read
  state are added with the feature.
- **Pinned toolchain.** Flutter 3.41.4 pins `meta` 1.17.0, so the newest mutually
  compatible riverpod/freezed set is pinned (riverpod 3.1.0, `riverpod_lint` 3.1.0,
  `freezed` 3.2.3, analyzer 8.4.x). Upgrade the whole set together, not one package at
  a time.

## What was cut (deliberately, for the foundation)

- All notices feature logic: fetching, All/Unread (and category) filters, unread badge,
  pull-to-refresh, optimistic mark-as-read and mark-all-read with rollback, double-tap
  guards, local read-state persistence, and the debug failure switch.
- Loading/empty/error UI, skeletons and the failure snackbar.
- Feature tests beyond the default template, screenshots and the screen recording.

## What I would do with more time

- Build the data layer: 5-second mock API with in-memory read flags, `SharedPreferences`
  persistence, DTO/entity mapping and typed failures.
- Implement the optimistic update + rollback flow and the `Retry` snackbar, with
  double-tap protection and instant badge updates.
- Add unit, widget and integration tests for the state machine (loading/empty/error,
  filters, optimistic rollback) plus golden tests for unread/expanded cards in both
  languages and themes.
- Audit accessibility (200% text scale, contrast, semantics) and verify light/dark
  parity on a real device.
- Add the optional category chips, swipe-with-undo and attachment chip, then CI
  (`analyze`, `format`, `test`) and screenshots/recording.

## Documentation

- [Assessment brief](docs/Assessment_Brief.pdf)
- [Design system](docs/design.md)
- [Architecture](docs/architecture.md)
- [Requirements checklist](docs/requirements.md)
- [AI usage log](docs/AI_PROMPTS.md)
- [Engineering guide](CLAUDE.md) · [Agent roles](AGENTS.md)

## AI usage log

All prompts are recorded in [`docs/AI_PROMPTS.md`](docs/AI_PROMPTS.md).
