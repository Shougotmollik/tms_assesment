# Notice Board (`ten_ms_assessment`)

A bilingual (**English / Bengali**) Flutter Notice Board application featuring optimistic read-state updates, category & unread filtering, swipe-to-dismiss with undo, light/dark theming, and a simulated Dio HTTP layer.

---

## Preview

- **Screen Recording:** [Watch App Walkthrough (`.mov`)](<app_preview/recording/Screen Recording 2026-12-11 at 9.52.55 PM.mov>)

<table>
  <tr>
    <td align="center">
      <img src="app_preview/screenshot/Simulator%20Screenshot%20-%20iPhone%2017%20-%202026-12-11%20at%2021.49.08.png" width="220" alt="Loading Skeleton" /><br />
      <sub><b>Loading Skeleton</b> (Light)</sub>
    </td>
    <td align="center">
      <img src="app_preview/screenshot/Simulator%20Screenshot%20-%20iPhone%2017%20-%202026-12-11%20at%2021.49.15.png" width="220" alt="Notice Feed" /><br />
      <sub><b>Notice Feed &amp; Filters</b> (Light)</sub>
    </td>
    <td align="center">
      <img src="app_preview/screenshot/Simulator%20Screenshot%20-%20iPhone%2017%20-%202026-12-11%20at%2021.50.12.png" width="220" alt="Notice Detail" /><br />
      <sub><b>Notice Detail &amp; Link</b> (Light)</sub>
    </td>
  </tr>
  <tr>
    <td align="center">
      <img src="app_preview/screenshot/Simulator%20Screenshot%20-%20iPhone%2017%20-%202026-12-11%20at%2021.49.25.png" width="220" alt="Settings Sheet" /><br />
      <sub><b>Settings &amp; State Previews</b> (Dark)</sub>
    </td>
    <td align="center">
      <img src="app_preview/screenshot/Simulator%20Screenshot%20-%20iPhone%2017%20-%202026-12-11%20at%2021.49.33.png" width="220" alt="Error State" /><br />
      <sub><b>Error State &amp; Retry</b> (Dark)</sub>
    </td>
    <td align="center">
      <img src="app_preview/screenshot/Simulator%20Screenshot%20-%20iPhone%2017%20-%202026-12-11%20at%2021.49.43.png" width="220" alt="Empty State" /><br />
      <sub><b>Empty State</b> (Dark)</sub>
    </td>
  </tr>
</table>

---

## Tech Stack & Structure

- **State Management:** `flutter_riverpod`, `riverpod_annotation`, `freezed`
- **Routing:** `go_router` (`/` feed, `/notice/:id` detail)
- **Networking & Persistence:** `dio` with `MockNoticesAdapter`, `shared_preferences`
- **Localization:** `easy_localization` (`en`, `bn` in `assets/translations/`)
- **Responsive UI & Theming:** `flutter_screenutil`, Material 3 + `ThemeExtension<AppTokens>`

```text
lib/
├── app/                     # App widget & composition root (bootstrapApp)
├── core/
│   ├── constants/           # Mock API latency config (AppConfig)
│   ├── network/             # Dio ApiClient & endpoint definitions
│   ├── router/              # GoRouter configuration
│   ├── theme/               # Light/Dark themes, AppTokens, themeModeProvider
│   └── widgets/             # Shared bottom sheet & state view components
└── feature/notices/
    ├── domain/              # Notice model, NoticeFailure, NoticesRepository
    ├── data/                # MockNoticesAdapter, NoticesRepositoryImpl, bootstrap
    └── presentation/        # Notices Riverpod notifier, views, widgets, utils
```

---

## How to Run

### Prerequisites
- [FVM](https://fvm.app/) configured with a Flutter SDK supporting Dart `^3.5.0`
- An iOS Simulator, Android Emulator, macOS/Chrome target, or physical device

### Setup & Launch
```bash
# 1. Install dependencies
fvm flutter pub get

# 2. (Optional) Regenerate Freezed & Riverpod files after editing @freezed / @riverpod
fvm dart run build_runner build --delete-conflicting-outputs

# 3. Run the app
fvm flutter run
```

### Verification
```bash
# Static analysis
fvm flutter analyze

# Run tests
fvm flutter test
```
> **Note:** `test/widget_test.dart` still contains the default Flutter counter template and has not yet been updated for `NoticeApp`.

---

## Key Decisions

1. **Composition Root & Clean Feature Boundaries**
   - `bootstrapApp()` (`lib/app/app_bootstrap.dart`) initializes `EasyLocalization`, constructs `NoticesRepositoryImpl` with `SharedPreferences` and `assets/data/notices.json`, and injects it via `noticesProvider.overrideWith(...)`.
   - Keeps domain models (`Notice`), repository contracts (`NoticesRepository`), data sources, and presentation cleanly separated.

2. **Realistic HTTP Simulation via `Dio` + `MockNoticesAdapter`**
   - Instead of stubbing repository methods directly, `ApiClient` executes real `Dio` requests against `MockNoticesAdapter` (`lib/feature/notices/data/service/mock_notices_adapter.dart`).
   - Simulates network latency (`AppConfig.loadDelay` = 5s on initial load to showcase the skeleton loader, `reloadDelay` = 350ms on refreshes, `saveDelay` = 500ms on mutations) and computes live `published_at` timestamps from `minutes_ago`.
   - Read notice IDs are persisted locally in `SharedPreferences` (`read_notice_ids`).

3. **Optimistic UI Updates with Rollback, Retry & Undo**
   - `Notices` (`@Riverpod(keepAlive: true)`) + `Freezed` `NoticesState` (`lib/feature/notices/presentation/provider/notice_provider.dart`) applies read/unread toggles, **Mark all read**, and swipe-to-dismiss immediately in UI state.
   - Failed mutations (`NoticeFailure`) roll back state and emit a `UiEvent` snackbar with a **Retry** action.
   - Swipe-to-dismiss and **Mark all read** emit **Undo** snackbars; undoing mark-all-read dispatches `markUnread` calls in parallel via `Future.wait`.

4. **Centralized Design System (`AppTokens`)**
   - Light and dark color schemes, semantic surfaces, category container/icon tokens, and spacing/radii are defined in `AppTheme` / `AppTokens` (`lib/core/theme/app_theme.dart`) and accessed via `context.tokens`.

5. **Bilingual Support & Reviewer State Previews**
   - UI copy uses `easy_localization` (`assets/translations/en.json`, `bn.json`), while `Notice` carries both `titleEn`/`titleBn` and `bodyEn`/`bodyBn`.
   - `SettingsSheet` (`lib/feature/notices/presentation/view/widgets/settings_sheet.dart`) allows switching theme (`System` / `Light` / `Dark`), language (`en` / `bn`), previewing **Normal / Error / Empty** states, and triggering a simulated save failure in debug builds (`kDebugMode`).

---

## What Was Cut

- **Live Backend & Authentication:** Uses `MockNoticesAdapter` and bundled `assets/data/notices.json` instead of a remote REST API, auth tokens, or pagination.
- **Automated Test Suite:** `fake_async` is included in `dev_dependencies`, but `test/widget_test.dart` remains the default counter smoke test rather than unit/widget tests for `Notices`, `MockNoticesAdapter`, and the views.
- **Persisted Dismissals & Theme Preference:** Swipe-to-dismiss updates only in-memory `NoticesState` (with Undo), and `themeModeProvider` resets to `ThemeMode.system` on restart instead of persisting to `SharedPreferences`.
- **Search & Custom Sorting:** Filtering is scoped to `All` / `Unread` and `NoticeCategory` (`exams`, `classes`, `general`), sorted newest-first.

---

## What I Would Do With More Time

1. **Comprehensive Unit & Widget Tests:** Replace `test/widget_test.dart` with `Notices` provider tests (using `fake_async` and repository mocks for optimistic updates, rollback/retry, and undo) plus widget tests for skeleton, empty, error, list, and detail screens.
2. **Real API Integration & Pagination:** Swap `MockNoticesAdapter` for a live REST backend, add paginated/infinite scrolling, and introduce offline caching.
3. **Full Local Persistence:** Persist `ThemeMode` and dismissed notice IDs in `SharedPreferences` (or local storage) alongside read IDs.
4. **Search, Push Notifications & Accessibility:** Add keyword search, deep-link routing from push notifications into `/notice/:id`, and screen-reader semantics/contrast audits across both English and Bengali layouts.
