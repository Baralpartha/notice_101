# Notice 101 — Design System

Mood: **calm, clear, scannable**. The screen should feel quiet. Unread notices stand
out at a glance; read notices recede without disappearing. Every color, space and
radius below is a theme token — widgets must never hard-code these values.

## 1. Palette

| Token | Hex | Role |
| --- | --- | --- |
| Primary | `#0891B2` | Primary actions, selected filters, unread accent, focus rings |
| Surface tint | `#E6F6FA` | Tinted surfaces, selected chip background, code/empty backdrops |
| Ink | `#0F2530` | Primary text in light mode; app background in dark mode |
| Accent / error | `#E5484D` | Errors, destructive emphasis, unread count in dense contexts |

The palette is intentionally small. Neutral surfaces and borders are derived from
`Ink` at low opacity rather than introducing new brand colors.

### Light mode mapping

| UI role | Value |
| --- | --- |
| Scaffold background | `#F7FBFC` (surface tint, softened) |
| Card / sheet surface | `#FFFFFF` |
| Primary / onPrimary | `#0891B2` / `#FFFFFF` |
| Text primary | `#0F2530` |
| Text secondary | `#0F2530` at 60–70% |
| Border (read card) | `#0F2530` at 12% |
| Border (unread card) | `#0891B2` at full strength, 1.5 px |
| Divider | `#0F2530` at 8% |
| Error / onError | `#E5484D` / `#FFFFFF` |
| Selected chip | tint `#E6F6FA`, text `#0891B2`, border primary |

### Dark mode mapping

| UI role | Value |
| --- | --- |
| Scaffold background | `#0F2530` (ink) |
| Card / sheet surface | `#153440` (ink lifted) |
| Elevated surface | `#1B3E4C` |
| Primary / onPrimary | `#3FC9E4` (lightened primary) / `#062A33` |
| Text primary | `#E6F6FA` |
| Text secondary | `#E6F6FA` at 65–75% |
| Border (read card) | `#E6F6FA` at 12% |
| Border (unread card) | `#3FC9E4` at full strength, 1.5 px |
| Divider | `#E6F6FA` at 8% |
| Error / onError | `#FF6B70` / `#2A0A0B` |
| Selected chip | primary at 18% over surface, text primary |

Primary is lightened in dark mode to keep AA contrast on dark surfaces. The underlying
brand intent (`#0891B2`) is unchanged.

## 2. Typography

System font stack (Roboto / Segoe / SF depending on platform; Noto Sans Bengali for
Bangla). Weight and size carry hierarchy; avoid all-caps in Bangla.

| Token | Size / line height | Weight | Use |
| --- | --- | --- | --- |
| `screenTitle` | 28 / 34 | 700 | Screen title |
| `sectionTitle` | 20 / 28 | 600 | Section headers, empty-state title |
| `cardTitle` | 16 / 22 | 600 (read) / 700 (unread) | Notice title |
| `body` | 15 / 22 | 400 | Notice preview and full body |
| `bodyStrong` | 15 / 22 | 600 | Emphasis inside body |
| `caption` | 12 / 16 | 400 | Time, category, metadata |
| `label` | 13 / 18 | 600 | Buttons, chips |
| `badge` | 11 / 14 | 700, tracking 0.4 | "New" label, unread count |

Bangla needs a little extra leading: use the same scale but allow line height +2–4 px;
never truncate Bangla labels to a single hard-coded height.

## 3. Spacing

4-based scale. Exposed as `AppSpacing` (ThemeExtension) with semantic getters.

| Token | Value | Typical use |
| --- | --- | --- |
| `xxs` | 4 | Icon-to-label gaps |
| `xs` | 8 | Chip gaps, tight stacks |
| `sm` | 12 | Gap between cards |
| `md` | 16 | Screen padding, card padding |
| `lg` | 24 | Section separation |
| `xl` | 32 | Large vertical breathing room |
| `xxl` | 48 | Empty/error illustration spacing |

## 4. Radius

| Token | Value | Use |
| --- | --- | --- |
| `sm` | 8 | Chips, badges, small controls |
| `md` | 12 | Notice cards |
| `lg` | 16 | Sheets, large containers |
| `pill` | 999 | Status pills, filter chips |

## 5. Components

### Notice card — unread

- Surface card, `md` radius, `md` padding, `sm` gap between cards.
- **Unread is obvious without color alone.** Combine all four cues:
  1. **Bold title** (`cardTitle` weight 700).
  2. **"New" text label** (pill badge, high-contrast, translated).
  3. **Leading dot or icon** before the title/category row.
  4. **Stronger border** (1.5 px primary) versus the read card's 1 px hairline.
- Category chip + published time on the metadata row.
- Body preview clamped to two lines with ellipsis.
- Whole card is a single large tap target (min 44 px). Semantics announce
  "Unread notice: <title>".

### Notice card — read

- Same layout, title weight 600, no dot, no "New" label, 1 px subtle border.
- Text uses secondary color; card still meets AA contrast.
- Body preview still clamped to two lines.

### Notice card — expanded (in place)

- The card grows in place to show the full body; there is **no separate detail
  screen** and no navigation.
- Optional attachment chip appears when a notice has a link.
- Expansion animates within `AppDurations.medium`; respect reduced motion.
- Opening marks the notice read immediately (optimistic); the badge counts down at
  once. If the save fails, the card returns to unread and a snackbar offers Retry.
- Provide a visible affordance (chevron up/down) and keep the full card tappable.

### Filter chips

- `All` and `Unread`, plus optional category chips in a horizontally scrollable row.
- Selected: surface-tint background, primary text/border. Unselected: transparent,
  subtle border, secondary text.
- Minimum 44 px tap target even when visually 32–36 px tall.
- Chips never encode state by color alone — the selected chip also has a checkmark or
  stronger border/weight.

### Unread badge

- Pill showing the unread count next to the `Unread` chip or the title.
- Caps display at `99+`; hides at zero (or shows nothing). Updates instantly on
  optimistic read.
- Uses the badge typography token and meets contrast in both modes.

### Snackbar (save failed / rollback)

- Friendly, translated message; **never a raw error**.
- Leading error icon/accent, message, and a `Retry` action.
- Duration long enough to act (≈6 s); Retry re-runs the failed save and restores the
  optimistic state on success.
- Announce via live region/semantics.

### Skeleton (loading)

- Show 4–5 skeleton cards that match the real card layout (dot, title lines, meta,
  two body lines).
- Calm pulse or static tint; no layout shift when data arrives.
- Respect reduced motion: fall back to a static skeleton.
- Must remain visible for the configured mock delay (skeleton is the loading state,
  not a spinner).

### Empty state

- Centered icon, `sectionTitle`, one short `body` line, generous `xxl` spacing.
- Generic empty: title "No notices yet" with subtitle
  "New notices from your school show up here". Unread filter empty: a friendly
  "You're all caught up" variant. Both fully translated.
- Optional refresh action; pull-to-refresh still works.

### Error state

- Centered error icon, friendly `sectionTitle`, short `body`, and a clear `Retry`
  button.
- Retry replays the failed load; show loading again while retrying.
- Optional debug affordance belongs behind a debug switch, not in the main UI.

### Pull to refresh

- `RefreshIndicator` tinted with primary; shows the same skeleton semantics where
  appropriate and never blocks the list.

## 6. Unread without color — the rule

Color is **never** the only signal. Every unread notice must simultaneously show all four cues:

1. bold title,
2. a translated "New" label,
3. a leading dot/icon,
4. a stronger border.

Read notices remove all four cues. This keeps the state obvious for color-blind users,
low-vision users and in grayscale screenshots.

## 7. Accessibility

- Contrast: body text ≥ 4.5:1, large text ≥ 3:1 in both modes.
- Tap targets ≥ 44×44 px, including chips and icon buttons.
- Semantic labels for unread state, unread count and icon-only actions.
- Text scale up to 200%: no fixed card heights; text wraps and cards grow.
- Reduced motion: skeletons and expansion degrade to static/fast transitions.
- Do not convey meaning by color alone (see the unread rule).
- Keyboard/focus order follows visual order on web and desktop.
- Bangla: no uppercase transforms; verify no clipping at increased text scale.
