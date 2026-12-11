# ten_ms_assessment

A bilingual (English / Bengali) Flutter Notice Board application built with Riverpod, Freezed, `go_router`, `dio`, `easy_localization`, and `flutter_screenutil`.

---

## How to Run

### Prerequisites
- [FVM](https://fvm.app/) with a Flutter SDK supporting Dart `^3.5.0`
- An iOS Simulator, Android Emulator, or physical device

### Steps
```bash
# 1. Install dependencies
fvm flutter pub get

# 2. (Optional) Regenerate Freezed & Riverpod files if you modify @freezed or @riverpod classes
fvm dart run build_runner build --delete-conflicting-outputs

# 3. Run the app
fvm flutter run
```

### Useful Checks
```bash
# Static analysis
fvm flutter analyze

# Run tests
fvm flutter test
```
> **Note:** `test/widget_test.dart` currently contains the default Flutter counter template and has not yet been updated for `NoticeApp`.

---

## Key Decisions

1. **Feature-First Layered Architecture & Composition Root**
   - Organized into `lib/app/`, `lib/core/`, and `lib/feature/notices/` (`domain/`, `data/`, `presentation/`).
   - `bootstrapApp()` (`lib/app/app_bootstrap.dart`) acts as the composition root: it initializes `EasyLocalization`, builds `NoticesRepositoryImpl` with `SharedPreferences` and `assets/data/notices.json`, and injects it via `noticesProvider.overrideWith(...)`.

2. **Realistic Networking via `Dio` + `MockNoticesAdapter`**
   - Instead of bypassing HTTP calls, `ApiClient` wraps `Dio` with a custom `MockNoticesAdapter` (`lib/feature/notices/data/service/mock_notices_adapter.dart`).
   - Simulates network latency (`AppConfig.loadDelay` = 5s on first load so the loading skeleton is visible, `reloadDelay` = 350ms on refreshes, `saveDelay` = 500ms on writes) and computes live `published_at` timestamps from `minutes_ago`.
   - Read notice IDs are persisted locally in `SharedPreferences` (`read_notice_ids`).

3. **Optimistic UI Updates with Rollback, Retry & Undo**
   - `Notices` (`@Riverpod(keepAlive: true)`) + `Freezed` `NoticesState` (`lib/feature/notices/presentation/provider/notice_provider.dart`) updates read state, mark-all-read, and swipe-to-dismiss immediately in UI state.
   - Failed mutations (`NoticeFailure`) roll back state and emit a `UiEvent` snackbar with a **Retry** action.
   - Swipe-to-dismiss and **Mark all read** emit **Undo** snackbars; undoing mark-all-read dispatches `markUnread` calls in parallel via `Future.wait`.

4. **Centralized Design Tokens (`ThemeExtension`) & Responsive Sizing**
   - Light and dark themes, semantic surfaces, category container/icon colors, and spacing/radii are defined in `AppTokens` / `AppTheme` (`lib/core/theme/app_theme.dart`) and accessed via `context.tokens`.
   - `flutter_screenutil` (`designSize: Size(375, 812)`) handles responsive scaling on mobile viewports.

5. **Bilingual Support & Reviewer State Previews**
   - UI strings use `easy_localization` (`assets/translations/en.json`, `bn.json`), and `Notice` models carry `titleEn`/`titleBn` and `bodyEn`/`bodyBn`.
   - `SettingsSheet` (`lib/feature/notices/presentation/view/widgets/settings_sheet.dart`) lets you switch theme (`System` / `Light` / `Dark`), language (`en` / `bn`), preview **Normal / Error / Empty** states, and trigger a simulated save failure in debug mode (`kDebugMode`).

---

## What Was Cut (Scope Trade-offs)

- **Real Backend & Authentication:** Uses `MockNoticesAdapter` and bundled `assets/data/notices.json` instead of live API endpoints, auth tokens, or pagination.
- **Automated Test Suite:** `fake_async` is configured in `pubspec.yaml`, but `test/widget_test.dart` is still the default counter smoke test rather than unit/widget tests for `Notices`, `MockNoticesAdapter`, and the views.
- **Persistent Dismissals & Theme Preference:** Swipe-to-dismiss only removes notices from in-memory `NoticesState` (with Undo), and `themeModeProvider` resets to `ThemeMode.system` on app restart rather than persisting to `SharedPreferences`.
- **Search & Custom Sorting:** Filtering is scoped to `All` / `Unread` and `NoticeCategory` (`exams`, `classes`, `general`), with fixed newest-first ordering.

---

## What I Would Do With More Time

1. **Comprehensive Unit & Widget Tests:** Replace `test/widget_test.dart` with provider tests (using `fake_async` and repository mocks for optimistic updates, rollback/retry, and undo) and widget tests covering skeleton, empty, error, list, and detail screens.
2. **Real API & Pagination:** Swap `MockNoticesAdapter` for a live REST backend, add paginated/infinite scrolling, and add offline-first caching.
3. **Full Local Persistence:** Persist `ThemeMode` and dismissed notice IDs in `SharedPreferences` (or a local DB) alongside read IDs.
4. **Search, Push Notifications & Accessibility:** Add keyword search, deep-link handling from push notifications into `/notice/:id`, and screen-reader semantics/contrast audits across both English and Bengali layouts.
