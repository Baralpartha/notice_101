# Notice 101 — Architecture

Feature-first clean architecture with a strict dependency direction and a single
composition root. This document describes the target design for the notices feature
(the foundation already scaffolds the folders and contracts).

## 1. Layers and dependency direction

```text
┌──────────────────────────────────────────────────────────────┐
│ presentation  (screens, widgets, Riverpod providers)         │
│   may import domain only                                     │
└───────────────────────────────┬──────────────────────────────┘
                                │ depends on
┌───────────────────────────────▼──────────────────────────────┐
│ domain  (entities, repository interfaces, use cases)         │
│   pure Dart: no data, no presentation, no Flutter UI         │
└───────────────────────────────▲──────────────────────────────┘
                                │ implements
┌───────────────────────────────┴──────────────────────────────┐
│ data  (DTO models, datasources, repository implementations)  │
│   depends on domain; wraps Dio + SharedPreferences           │
└──────────────────────────────────────────────────────────────┘

Composition root (main.dart / app.dart) is the only place that
sees both domain interfaces and data implementations.
```

Hard rules:

- `presentation` **never** imports `data`.
- `domain` imports nothing from `data` or `presentation` (and no Flutter widgets).
- `data` may import `domain`; it implements domain repository interfaces and maps
  DTOs to entities.
- `core` never imports `features/*`.

## 2. Data flow

```mermaid
flowchart LR
  UI["NoticesScreen / widgets"] -->|watch / call| N["NoticesController\n(AsyncNotifier)"]
  N -->|invoke| UC["Use cases\n(GetNotices, MarkRead, MarkAllRead)"]
  UC -->|call| RI["NoticesRepository\n(domain interface)"]
  RI -.provided by.-> RImpl["NoticesRepositoryImpl\n(data)"]
  RImpl -->|GET /notices| RDS["Remote datasource\n(Dio mock API)"]
  RImpl -->|POST /notices/{id}/read| RDS
  RImpl -->|POST /notices/read-all| RDS
  RImpl <-->|read flags| LDS["Local datasource\n(SharedPreferences)"]
```

Runtime sequence for a load:

1. The controller enters `loading` and the screen renders skeletons.
2. `GetNotices` calls `NoticesRepository.fetchNotices`.
3. The repository calls the mock remote datasource (≈5 s delay to keep skeletons
   visible), maps DTOs to entities, and merges locally persisted read flags.
4. The controller emits `data` (possibly empty after filtering).
5. On failure, the controller emits `error` with a typed `Failure`; the screen shows
   the friendly error state with Retry.

## 3. Provider map

Providers are declared with `riverpod_annotation` (`@riverpod`) and generated into
`*.g.dart`. Concrete implementations are injected at the composition root.

| Provider | Kind | Provides | Notes |
| --- | --- | --- | --- |
| `noticesRepositoryProvider` | `Provider` | `NoticesRepository` (domain) | Overridden in `ProviderScope` with the data implementation |
| `getNoticesProvider` | `Provider` | `GetNotices` use case | Depends on repository interface |
| `markNoticeReadProvider` | `Provider` | `MarkNoticeRead` use case | Optimistic single-item read |
| `markAllReadProvider` | `Provider` | `MarkAllRead` use case | Optimistic bulk read |
| `noticesFilterProvider` | `NotifierProvider` | `NoticesFilter` (`all` / `unread`) | Drives the list query |
| `noticesControllerProvider` | `AsyncNotifierProvider` | `NoticesState` | Loading/data/empty/error + mutations |
| `visibleNoticesProvider` | derived `Provider` | `List<Notice>` | Applies the active filter |
| `unreadCountProvider` | derived `Provider` | `int` | Counts unread, powers the badge |
| `debugFailureProvider` | `NotifierProvider` | `DebugFailureMode` | Debug-only: fail next load/save once |

Rule: only the composition root maps the interface to an implementation. Screens and
other providers never import the data layer.

## 4. Notice list state machine

```mermaid
stateDiagram-v2
  [*] --> Loading: init / refresh
  Loading --> Loaded: fetch ok, items > 0
  Loading --> Empty: fetch ok, items == 0
  Loading --> Error: fetch failed
  Empty --> Loading: refresh / retry
  Error --> Loading: retry / pull-to-refresh
  Loaded --> Loading: pull-to-refresh
  Loaded --> Empty: filter yields no items
  Empty --> Loaded: filter yields items

  Loaded --> Mutating: markRead / markAllRead
  Empty --> Mutating: markAllRead (no-op)
  Mutating --> Loaded: save ok
  Mutating --> Loaded: save failed -> rollback + snackbar
```

Notes:

- `Loading`, `Empty`, `Error` are **screen states**, not just list lengths. The Unread
  filter with zero unread shows the friendly "You're all caught up" empty variant
  while the screen is otherwise `Loaded`.
- Mutations are optimistic: the UI reflects the new read state before the network call
  resolves. The `Mutating` phase is bookkeeping for disabling double taps.
- A failed mutation never leaves the UI in a raw error state; it rolls back to the
  previous snapshot and surfaces a snackbar with Retry.

## 5. Optimistic mark-as-read and rollback

Single read (on expand):

```mermaid
sequenceDiagram
  autonumber
  actor U as User
  participant C as NoticesController
  participant Repo as NoticesRepository
  participant API as Mock API
  participant UI as NoticesScreen

  U->>UI: Tap unread notice (expand in place)
  UI->>C: markRead(id)
  C->>C: guard: ignore if already read / in flight
  C->>C: snapshot previous state
  C->>UI: emit optimistically (isRead=true, count-1)
  C->>Repo: markRead(id)
  Repo->>API: POST /notices/{id}/read
  alt save ok
    API-->>Repo: 200 { id, is_read: true }
    Repo-->>C: success
    C->>C: persist read flag locally
  else save failed
    API-->>Repo: error / timeout
    Repo-->>C: Failure
    C->>UI: rollback to snapshot (isRead=false, count+1)
    C->>UI: show snackbar with Retry
    U->>UI: Tap Retry
    UI->>C: markRead(id) again
  end
```

Mark all read uses the same pattern with a bulk snapshot:

1. Guard against double taps while a save is in flight.
2. Snapshot the read flags of all currently unread notices.
3. Optimistically set all to read and zero the badge.
4. `POST /notices/read-all`.
5. On success, persist the new read flags. On failure, restore the snapshot, restore
   the badge, and show the retry snackbar.

Persistence:

- The mock API keeps read flags in memory; a successful read is reflected by the next
  `GET /notices`.
- Read flags are also written to `SharedPreferences` so they survive an app restart.
- On startup, local flags are merged into the fetched notices.

## 6. Error model

- Datasources throw typed exceptions (`NetworkException`, `ServerException`,
  `StorageException`).
- Repositories translate exceptions into domain `Failure` values carrying a
  translation key, never a raw message.
- Presentation maps failures to friendly, translated UI (error state or snackbar).
- The debug switch can force the next load or save to fail once, enabling the error
  state and rollback demos without randomness.
