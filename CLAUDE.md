# CLAUDE.md — Notice 101 Engineering Guide

This file is the single source of truth for how Notice 101 is built. Every agent and
human contributor must read it before touching the codebase.

## 1. Project overview

Notice 101 is a small, single-screen student notice board. Students see a list of
notices, unread items stand out at a glance, tapping a notice expands it in place and
optimistically marks it read, and a failed save rolls back kindly with a retry
snackbar. Read state survives an app restart. The product is bilingual (English and
Bangla) and supports light and dark mode.

Current state: **feature complete (assessment scope)**. Notices are fetched through a
Dio mock adapter with a 5s configurable delay, rendered with loading/empty/error
states, expandable in place, and support optimistic mark-read/mark-all with rollback.
Read state is kept in mock API memory and persisted via SharedPreferences. UI is
bilingual (EN/BN), light/dark themed, and includes debug fail-once controls for load/save.

## 2. Stack

| Concern | Choice |
| --- | --- |
| Framework / language | Flutter (stable) with Dart 3 |
| State management | `flutter_riverpod` + `riverpod_annotation` codegen |
| Routing | `go_router` |
| Immutable models | `freezed` + `freezed_annotation` |
| Serialization | `json_serializable` + `json_annotation` |
| Localization | `easy_localization` (English + Bangla) |
| Lints | `flutter_lints`, `riverpod_lint` |
| Codegen | `build_runner` |

### Version pinning note

The project runs on Flutter 3.41.4 / Dart 3.11.1, which pins `meta` to 1.17.0. The
newest mutually compatible stable set at the time of setup is:

- `flutter_riverpod` 3.1.0, `riverpod_annotation` 4.0.0, `riverpod_generator` 4.0.0+1,
  `riverpod_lint` 3.1.0
- `freezed` 3.2.3, `json_serializable` 6.11.2
- analyzer 8.4.0 (resolved transitively)

Do not bump these independently. Re-resolve the whole set together and re-run
`dart run build_runner build` after any upgrade.

## 3. Commands

```bash
# Install / restore dependencies
flutter pub get

# Run the app (choose a device if needed)
flutter run
flutter run -d chrome

# Code generation (once)
dart run build_runner build --delete-conflicting-outputs

# Code generation (while developing)
dart run build_runner watch --delete-conflicting-outputs

# Static analysis (must be clean)
flutter analyze

# Formatting (must be applied)
dart format .

# Tests
flutter test
```

## 4. Architecture

Feature-first clean architecture. Each feature owns three layers:

```text
lib/
  main.dart                 # bootstrap: bindings, easy_localization, ProviderScope
  app.dart                  # MaterialApp.router, theme, localization delegates
  core/
    theme/                  # palette, ThemeData, spacing/radius/typography extensions
    router/                 # go_router configuration
    localization/           # supported locales + config
  features/
    notices/
      data/
        datasources/        # remote (mock API) + local read-state storage contracts
        models/             # freezed DTOs with json mapping
        repositories/       # implementations of the domain repository interface
      domain/
        entities/           # freezed entities, framework-agnostic
        repositories/       # abstract repository interfaces
      presentation/
        providers/          # riverpod_annotation providers
        screens/            # pages / screen widgets
```

### Import rules (hard rules)

- `presentation` may import `domain` only. **Presentation never imports `data`.**
- `domain` imports nothing from `data` or `presentation` (and no Flutter widgets).
- `data` may import `domain` (implements its interfaces and maps to entities).
- Dependencies are wired once in the composition root (`main.dart` / `app.dart` via
  `ProviderScope` overrides). Presentation consumes domain interfaces through
  providers only.
- `core` must not import any `features/*` code.

### Data flow

```text
Widget -> Riverpod notifier -> Use case -> Repository interface (domain)
       -> Repository impl (data) -> Remote datasource (mock API) + local storage
```

## 5. Folder rules

- Put code in the feature that owns it. Only truly shared code goes in `core`.
- One public class per file, file name in `snake_case.dart`.
- Generated files (`*.g.dart`, `*.freezed.dart`, `*.gr.dart`) live next to their source
  and are committed. Never edit them by hand; they are excluded from analysis.
- Widgets used by exactly one screen live in that feature's `presentation/widgets`.
- No business logic inside widgets. Widgets render state and dispatch intents.

## 6. Coding conventions

- Dart 3 style, `const` constructors wherever possible, `final` by default.
- Single quotes; trailing commas are handled by `dart format` — run it.
- Use `async`/`await`; never leave a future unawaited unless intentionally fire-and-forget.
- Errors are modelled as typed failures/exceptions. User-facing messages are
  translation keys, never raw exception text.
- Public API of a layer is its interface; keep implementations private where possible.
- Prefer composition and small widgets/functions over inheritance.
- No comments unless they explain non-obvious intent (do not narrate the code).

## 7. Definition of done

A task is done only when:

- [ ] The feature matches `docs/requirements.md` and `docs/design.md`.
- [ ] `flutter analyze` reports zero issues.
- [ ] `dart format .` has been applied.
- [ ] `flutter test` passes (add/adjust tests for new behavior).
- [ ] `dart run build_runner build` runs cleanly if models/providers changed.
- [ ] All user-facing strings are in `assets/translations/en.json` and `bn.json`.
- [ ] All colors, spacing and radii come from the theme extensions.
- [ ] Light and dark mode both look correct.
- [ ] Unread state is obvious without relying on color alone.
- [ ] Layer import rules are respected.
- [ ] The change is committed in small, meaningful commits.

## 8. Hard rules (never break)

1. **Never hard-code user text.** Use `easy_localization` keys in both `en.json` and
   `bn.json`.
2. **Never hard-code colors, spacing or radii** in widgets. Use
   `Theme.of(context)` / the `AppSpacing`, `AppRadius`, `AppTypography` and color
   extensions.
3. **Screens never import the data layer.** Go through a domain interface + provider.
4. **Domain imports no Flutter UI, data or presentation code.**
5. **Run `flutter analyze` and `dart format .` before finishing any task.**
6. **Commit in small, meaningful commits** with conventional prefixes
   (`chore:`, `docs:`, `feat:`, `fix:`, `test:`, `refactor:`).
7. **Mock data only.** No real API keys or secrets, ever.
8. **No raw errors in the UI.** Map failures to friendly, translated messages.
