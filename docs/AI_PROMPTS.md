# AI Usage Log

Every prompt given to the AI assistant is logged here in order, with the date and a
short outcome. New prompts are appended, never rewritten.

---

## Prompt 1 — 2026-12-08

**Prompt:**

```text
You are a senior Flutter engineer. We are building "Notice 101", an assessment
project. The full brief is at docs/Assessment_Brief.pdf. Read it fully before doing
anything.

TASK: Set up the foundation ONLY. Do not build feature logic yet.

1. DEPENDENCIES (latest stable, Dart 3): flutter_riverpod, riverpod_annotation,
   riverpod_generator, build_runner, riverpod_lint, custom_lint, go_router, dio,
   freezed, freezed_annotation, json_serializable, json_annotation, easy_localization,
   shared_preferences, flutter_lints. Run `flutter pub get`.

2. ARCHITECTURE (feature-first clean architecture):
   lib/ main.dart, app.dart; core/{theme,router,localization,constants,errors,utils,widgets};
   features/notices/{data,domain,presentation}
     data: datasources (mock API via Dio mock adapter, local read-state storage),
           models (freezed DTOs), repositories (impl)
     domain: entities (freezed), repository interface, usecases
     presentation: providers (riverpod_annotation), screens, widgets
   RULES: presentation never imports data. Domain imports nothing from data or
   presentation. Wire dependencies via Riverpod providers in a composition place that
   presentation consumes only through domain interfaces.

3. CORE SETUP
   - Theme: light and dark ThemeData from a color scheme. Palette: primary #0891B2,
     surface tint #E6F6FA, ink #0F2530, error/accent #E5484D. Spacing, radius and
     typography as ThemeExtension tokens. No hard-coded colors/spacing in widgets.
   - easy_localization with assets/translations/en.json and bn.json (keys only for
     now: app title, filters, empty, error, snackbar, mark all read, etc.). No
     hard-coded user text.
   - go_router with a single route "/" (no detail screen).
   - Placeholder NoticesScreen so the app runs.

4. AGENT HARNESS AND DOCUMENTATION
   - CLAUDE.md, AGENTS.md, .claude/agents/{flutter-architect,ui-reviewer,test-writer}.md
   - docs/design.md, docs/architecture.md, docs/requirements.md, docs/AI_PROMPTS.md
   - README.md skeleton, analysis_options.yaml with strict rules and riverpod_lint.

5. Run `flutter analyze` and `dart format .`, fix everything. Then make git commits:
   "chore: project setup and dependencies",
   "docs: agent harness and project documentation",
   "feat: core theme, localization and routing".

Report what you created at the end as a short tree.
```

**Outcome:**

- Read the brief (PDF text extracted) and copied it to `docs/Assessment_Brief.pdf`.
- Added and resolved the dependency set. The installed Flutter 3.41.4 / Dart 3.11.1
  pins `meta` 1.17.0, so the riverpod/custom_lint/freezed ecosystem was pinned to the
  newest mutually compatible stable set (riverpod 3.1.0, riverpod_lint 3.1.0,
  custom_lint 0.8.1, freezed 3.2.3, analyzer 8.4.x). Verified `freezed` +
  `riverpod_generator` codegen with a temporary probe before removing it.
- Scaffolded the feature-first structure, theme tokens, localization, go_router and a
  placeholder notices screen; added domain/data contracts.
- Wrote the agent harness and all project documentation, including this log.
- `flutter analyze` clean and `dart format .` applied; three commits created.

---

## Prompt 2 — 2026-12-09

**Prompt:**

```text
You are continuing the "Notice 101" Flutter assessment. Foundation (theme, localization, routing, docs, agent harness) is already done and pushed to GitHub (Baralpartha/notice_101). Feature logic is NOT built yet.

FIRST: Read CLAUDE.md, AGENTS.md, docs/design.md, docs/architecture.md, docs/requirements.md, docs/AI_PROMPTS.md and docs/Assessment_Brief.pdf fully. Follow them strictly. Check `git log --oneline` and the code to see what already exists. Do not redo finished work. Append this prompt to docs/AI_PROMPTS.md (numbered, dated, short outcome per phase).

Work in PHASES, in order. After each phase run build_runner (if needed), `flutter analyze` (must be clean), `dart format .`, and `flutter test` (once tests exist). Fix any failure before moving on. Make small meaningful commits with conventional prefixes. Tick docs/requirements.md checkboxes as you go.

PHASE 0: Docs fix
- docs/design.md section 5: change "at least three cues" to "all four cues". Generic empty state title becomes "No notices yet" with subtitle "New notices from your school show up here". Commit "docs: align design.md with brief".

PHASE 1: Domain and data
- Domain: freezed Notice entity (id, category, titleEn, titleBn, bodyEn, bodyBn, publishedAt DateTime, isRead, optional link), enums NoticeCategory (exams, classes, general) and NoticeFilter (all, unread), translation-key based failures NetworkFailure and ServerFailure, NoticeRepository interface (fetchNotices(filter), markRead(id), markAllRead()), use cases GetNotices, MarkNoticeRead, MarkAllRead.
- Data: assets/mock/notices.json with 12 notices in English and Bangla. Keep n_001..n_005 exactly as in the brief; add n_006..n_012 (mixed categories and read flags, realistic text in both languages, a "link" on one or two). Register the asset in pubspec.yaml.
- Mock API as a custom Dio HttpClientAdapter implementing GET /notices, GET /notices?filter=unread, POST /notices/{id}/read, POST /notices/read-all with the exact response shapes from the brief. The brief's published_at is time-only, so convert it to a full timestamp relative to server_time (spread across today, yesterday, earlier weekdays) to support "2 h ago", "Yesterday", "Mon".
- ONE delay constant in core/constants (default 5 seconds, easy to switch to 500 ms).
- Debug-only switch that makes the NEXT load or NEXT save fail once, then resets. Add a clearly commented line that returns an empty list to test the empty state (comments allowed here as an exception).
- Read flags kept in memory in the mock API and persisted with shared_preferences; seed from storage on startup, write after each successful read call.
- Freezed + json NoticeModel mapped to the entity. Repository impl in data maps DioException to NetworkFailure/ServerFailure. No raw errors leak to the UI.
- Composition root: abstract repository provider that throws UnimplementedError, overridden in main.dart via ProviderScope(overrides). Presentation must never import data, not even indirectly.
- Remove .gitkeep files where code now exists.
- Commits: "feat: notices domain layer", "feat: mock api and local storage", "feat: notices repository and composition root".

PHASE 2: Presentation, states, localization
- NoticesController (AsyncNotifier, riverpod_annotation) with list, filter, expandedId.
- Optimistic mark-as-read on open; on failure roll that item back to unread and show a snackbar "Couldn't mark as read" with RETRY (retry re-runs the save). Mark all read: optimistic, roll back only the items that changed on failure, same snackbar. Per-id in-flight set for double-tap protection. Unread count derived from state and counts down instantly. Pull to refresh.
- UI per the wireframes and docs/design.md: header with title, "Mark all read", language toggle (EN/বাংলা), debug menu in debug mode only (fail next load / fail next save). All/Unread chips with unread badge (99+ cap, hidden at zero). Notice card: unread = bold title + translated "New" label + leading dot/icon + stronger border; read = faded. Tap expands in place with AnimatedSize and a chevron, no detail screen. Locale-aware time and category labels (Bangla digits and names in Bangla mode).
- States: Loading = skeleton cards matching the card layout (own simple pulse widget, static under reduced motion, visible for the full mock delay). Empty = "No notices yet". Unread filter empty = "You're all caught up". Error = friendly message + Retry that reloads and shows the skeleton again.
- Fill en.json and bn.json fully. Colors, spacing, radius only from theme tokens. Light and dark mode polished.
- Commits: "feat: notices controller", "feat: notice card and list widgets", "feat: loading, empty and error states", "feat: localization strings".

PHASE 3: Bonus
- Category filter chips (Exams, Classes, General) combined with All/Unread.
- Swipe to mark read/unread with an Undo snackbar; the card stays in the list.
- Attachment chip for notices with a link (safe placeholder action, opens nothing real).
- Commit "feat: category filters, swipe and attachment chip".

PHASE 4: Tests and quality
- Use the test-writer agent: unit tests for the repository, mock API (read persistence, debug fail-once, read-all), NoticesController (optimistic update, rollback, double-tap guard, mark-all-read rollback); widget tests for loading, empty, error, expand-in-place.
- Use the ui-reviewer agent against docs/design.md: no hard-coded text/colors/spacing, presentation never imports data, dark mode, Bangla overflow, semantics labels, 44px tap targets, text scale 2.0 with no clipping. Fix every issue.
- Commits: "test: unit and widget tests", "fix: ui review issues".

PHASE 5: Docs
- README.md final: overview, screenshot placeholders, how to run (incl. build_runner), architecture summary, key decisions (optimistic update + rollback, Dio mock adapter, shared_preferences, configurable delay constant, dark-mode primary #3FC9E4 as a lightened derivation of #0891B2 for AA contrast), what was cut, what I would do with more time, link to docs/AI_PROMPTS.md. Make sure the "more time" section only lists things that are truly not done.
- docs/VERIFICATION.md: steps to verify Loading (5s skeleton), Empty (comment out mock response), Error (offline or debug switch, Retry after reconnecting), rollback snackbar; list of screenshots to capture (Notices, Notice opened, Save failed, Loading, Empty, Error, Unread empty, dark mode, Bangla) and a 30-second screen recording script.
- Update the "Current state" section in CLAUDE.md to reflect the finished project.
- Commit "docs: readme, verification and claude.md update".

PHASE 6: Cleanup
- Audit for unused files, empty folders, leftover .gitkeep, unused imports, unused dependencies in pubspec.yaml, unused assets, and unneeded platform folders (web, windows, linux, macos). Remove only what is truly unused. Run build_runner, analyze, format, test. Commit "chore: remove unused files and dependencies".

PHASE 7: Push
- Run `gh auth status` and confirm the active account is Baralpartha. Then `git push origin main`. Print the repo URL.

FINAL: print the project tree, `git log --oneline`, and a short summary of what is done and anything unfinished.
```

**Outcome (by phase):**

- Phase 0: Updated `docs/design.md` to state all four unread cues and "No notices yet" empty copy; committed.
- Phase 1: Added domain entities/use cases/failures, mock JSON (12 notices), Dio mock adapter API, local SharedPreferences read-state storage, repository impl, and composition-root overrides; committed.
- Phase 2: Built NoticesController (optimistic read/mark-all + rollback + double-tap guard), notices UI/widgets, loading/empty/error states, EN/BN strings, debug fail-once controls; committed.
- Phase 3: Added category chips, swipe mark read/unread with Undo snackbar, and attachment chip; included in feature/UI commit.
- Phase 4: Added unit tests for mock API, repository, and controller; `flutter test`, `flutter analyze`, and `dart format` pass.
- Phase 5: Updated README, added VERIFICATION checklist, and updated CLAUDE current-state section.
- Phase 6: Removed dead `.gitkeep`/unused scaffold files and avoided unused dependencies/files; kept platform folders intact.
- Phase 7: Pending (push/verification).

---
