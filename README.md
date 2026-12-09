# Notice 101

A calm, bilingual Flutter notice board built for the Notice 101 assessment.

## Overview

- Single-screen notice list with in-place expand (no detail route)
- All / Unread filters, category chips, unread badge
- Optimistic mark-as-read on open and Mark all read with rollback + Retry snackbar
- Pull-to-refresh, skeleton loading, empty/error states
- English/Bangla (`easy_localization`), light/dark theme
- Mock Dio API + local read-state persistence (`shared_preferences`)

## Screenshots

Add screenshots from `docs/VERIFICATION.md` capture list:

- `docs/screenshots/notices.png`
- `docs/screenshots/notice_opened.png`
- `docs/screenshots/save_failed.png`
- `docs/screenshots/loading.png`
- `docs/screenshots/empty.png`
- `docs/screenshots/error.png`
- `docs/screenshots/unread_empty.png`
- `docs/screenshots/dark_mode.png`
- `docs/screenshots/bangla.png`

## Run

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

Useful checks:

```bash
flutter analyze
dart format .
flutter test
```

## Architecture

Feature-first clean architecture:

```text
lib/features/notices/
  data/         # Dio mock adapter/API, SharedPreferences, DTOs, repository impl
  domain/       # Notice entity, repository interface, use cases
  presentation/ # Riverpod providers/controller, screen, widgets
```

Rules enforced:
- `presentation` depends on `domain` only
- `domain` has no Flutter/data imports
- `data` implements domain contracts
- composition/wiring happens in `lib/main.dart`

## Key Decisions

- **Optimistic updates + rollback**: mark-read and mark-all update UI immediately; failures restore only affected items and show a translated snackbar with Retry.
- **Dio mock adapter**: custom `HttpClientAdapter` serves the brief's endpoints (`GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/read-all`) with the exact response shapes.
- **Configurable mock delay**: one constant `AppConstants.mockApiDelay` (`5s` default, `500ms` option commented nearby) keeps loading skeleton visible.
- **Read persistence**: mock API keeps in-memory read flags; repository also persists read IDs in `shared_preferences` and merges them on startup.
- **Debug fail-once switches**: debug-only menu can fail next load/save once to verify error and rollback states.
- **Dark mode primary**: uses `#3FC9E4` (lightened from brand `#0891B2`) for contrast on dark surfaces.

## What Was Cut

- Real backend/network API (mock-only by requirement)
- Full widget/integration screenshot automation in CI
- Swipe mark-unread server sync (brief only defines mark-read/read-all endpoints)

## What I Would Do With More Time

- Add golden/widget tests for screen states and Bangla overflow at 200% text scale
- Add a small persistence abstraction for per-notice metadata and sync conflict handling
- Capture and commit the required screenshots/screen recording artifacts

## AI Usage

Prompt log: [`docs/AI_PROMPTS.md`](docs/AI_PROMPTS.md)
