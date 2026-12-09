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
