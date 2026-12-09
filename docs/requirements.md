# Notice 101 — Requirements Checklist

Copied from `docs/Assessment_Brief.pdf` and split into checkable items. `[x]` = done at
the current stage; `[ ]` = outstanding. The current stage is **foundation only**, so
feature behavior below is intentionally unchecked.

## Must have

- [ ] Fetch notices through a repository from a mock API (local JSON answered after
      ~5 s delay; Dio mock adapter or a plain fake class).
- [ ] List with **All / Unread** filter chips and an unread count badge.
- [ ] Pull to refresh.
- [ ] Optimistic mark-as-read on open and **Mark all read**, both with rollback if the
      mock save fails.
- [ ] Protect against double taps.
- [ ] Tapping a notice expands it in place to show the full text; no separate detail
      screen.
- [ ] Read state survives an app restart (local storage).
- [ ] Unread items are obvious without relying on color alone.

## Bonus (optional)

- [ ] Category filter chips.
- [ ] Swipe to mark read/unread with undo.
- [ ] Attachment chip when a notice has a link.

## Screen states

- [ ] **Loading** — skeleton placeholders remain visible for the ~5 s mock delay.
- [ ] **Empty** — empty-state UI shown when the mock response yields no notices.
- [ ] **Error** — friendly error message with a Retry action; Retry works after
      reconnecting.
- [ ] **Unread filter empty** — friendly "You're all caught up" variant.

## UI/UX requirements

- [ ] Unread is obvious without color alone (bold title + "New" label + leading
      dot/icon + stronger border).
- [ ] Tapping a notice expands it in place and marks it read instantly; the unread
      badge counts down at once.
- [ ] Failed save rolls back kindly: the item becomes unread again and a snackbar
      offers Retry; no raw error.
- [ ] Pull-to-refresh and skeletons throughout.

## Data

- [ ] Mock JSON with 12 notices in English and Bangla (category, time, read flag).
- [ ] No random errors: a debug switch makes the next load or save fail once.
- [ ] Read flags kept in mock API memory and persisted locally.

## API contract

- [ ] `GET /notices` → `200 { server_time, notices: [...] }`.
- [ ] `GET /notices?filter=unread` → `200` same shape, unread only.
- [ ] `POST /notices/{id}/read` → `200 { id, is_read: true }`.
- [ ] `POST /notices/read-all` → `200 { updated: <count> }`.

## Stack and rules

- [x] Latest stable Flutter, Dart 3.
- [x] `flutter_riverpod` with `riverpod_annotation` codegen.
- [x] `go_router`, `freezed`.
- [x] Folders per feature: `features/<name>/{data,domain,presentation}`.
- [x] Screens never import the data layer (rule documented and enforced by review).
- [ ] Bangla and English with `easy_localization`; no hard-coded user text.
      (Configuration and translation files are in place; feature strings pending.)
- [x] Colors and spacing from the theme; light and dark mode.
- [x] Mock data only; no real API keys.

## Deliverables

- [x] Git repo (initialized; foundation committed in meaningful commits).
- [x] `flutter analyze` clean and code formatted.
- [x] README: how to run, key decisions, what was cut, what to do with more time.
- [x] AI usage log in `docs/AI_PROMPTS.md`, linked from the README.
- [ ] Screenshots of every screen on one phone.
- [ ] 30-second screen recording.
- [ ] At least 3 meaningful commits (foundation has 3; feature commits to follow).

## Foundation scope completed in this stage

- [x] All dependencies added and `flutter pub get` succeeds.
- [x] Feature-first folder structure and layer contracts scaffolded.
- [x] Theme: light/dark `ThemeData`, palette, `AppSpacing`, `AppRadius`,
      `AppTypography` ThemeExtensions.
- [x] `easy_localization` configured with `assets/translations/en.json` and `bn.json`.
- [x] `go_router` with a single `"/"` route and a placeholder `NoticesScreen`.
- [x] `CLAUDE.md`, `AGENTS.md`, `.claude/agents/*`, and `docs/*`.
- [x] Strict `analysis_options.yaml` with `riverpod_lint`.
- [x] `flutter analyze` clean, `dart format .` applied.
