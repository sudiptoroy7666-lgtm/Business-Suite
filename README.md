# Enterprise Business Suite

**Single-binary enterprise Flutter app** combining seven industry-specific business modules with role-based access control (RBAC). The frontend runs fully against mock repositories by default and can be pointed at a real backend with zero UI changes.

- **Dart package:** `enterprise_app`
- **Android namespace:** `com.example.all_in_one_business_app`
- **Version:** 1.0.0+1
- **Platforms:** Android, iOS, Web, Windows, macOS, Linux

---

## What This App Does

The app is a multi-tenant enterprise suite. One Flutter binary hosts seven modules. A backend drives all business logic; the frontend handles session management, permission-based navigation, typed API integration, and consistent UI states.

### Modules

| Module | Business Domain | Entity | Routes |
|---|---|---|---|
| **Seed CRM** | Seed factory & distribution | Distributor lead | `/seed-crm/distributors`, `/seed-crm/distributors/new`, `/seed-crm/distributors/:id` |
| **Manufacturing HRM** | Manufacturing plant | Factory worker | `/manufacturing/workers`, `/manufacturing/workers/new`, `/manufacturing/workers/:id` |
| **Dental Inventory** | Dental clinic / doctor chamber | Dental supply | `/dental/supplies`, `/dental/supplies/new`, `/dental/supplies/:id` |
| **Hospital Billing** | Hospital in-house billing | Patient bill | `/hospital/patient-bills`, `/hospital/patient-bills/new`, `/hospital/patient-bills/:id` |
| **Industrial Accounting** | Industrial / heavy industry | Expense | `/industrial/expenses`, `/industrial/expenses/new`, `/industrial/expenses/:id` |
| **Diagnostic Admin** | Diagnostic center | Lab center | `/diagnostic/lab-centers`, `/diagnostic/lab-centers/new`, `/diagnostic/lab-centers/:id` |
| **Garment POS** | Garments & merchandising retail | Product / Sale order | `/garment-pos`, `/garment-pos/history` |

Access to each module is controlled by permission strings, not hardcoded role names.

---

## Technology Stack

| Concern | Technology | Version |
|---|---|---|
| Framework | Flutter | 3.44.9 (Dart 3.10) |
| State management | Riverpod 2 + riverpod_generator | 2.6.1 / 2.4.0 |
| Routing | go_router | 13.2.5 |
| Networking | Dio + Retrofit | 5.11.0 / 4.0.3 |
| Models | Freezed + json_serializable | 2.5.2 / 6.8.0 |
| Secure storage | flutter_secure_storage | 9.2.4 |
| Date/number formatting | intl | 0.19.0 |
| Typography | google_fonts (Inter) | 6.3.3 |
| Charts | fl_chart | 0.66.2 |
| Animations | flutter_animate | 4.5.2 |
| Code generation | build_runner | 2.4.13 |

---

## Prerequisites

- **Flutter SDK** 3.44.9 (stable channel)
- **Dart SDK** >= 3.0.0 < 4.0.0
- **Android SDK** with compileSdk 35, targetSdk 35, minSdk 21
- **Java 17** (JVM target)
- **Kotlin** 2.3.20
- **Gradle** 9.1.0
- For iOS/macOS: Xcode and CocoaPods
- For web: Chrome
- For Windows: Visual Studio with Desktop development workload
- For Linux: Clang, CMake, GTK development packages

---

## Project Setup

```bash
# Install dependencies
flutter pub get

# Run code generation (required before first run)
flutter pub run build_runner build --delete-conflicting-outputs

# Verify project health
flutter analyze
```

---

## Running the App

```bash
# Run with mock data (default — no backend required)
flutter run

# Run on a specific device
flutter run -d chrome
flutter run -d windows
flutter run -d macos
flutter run -d android
flutter run -d linux

# Run against real backend
flutter run \
  --dart-define=USE_MOCKS=false \
  --dart-define=API_BASE_URL=https://your-api.example.com/v1
```

Environment flags:

| Flag | Default | Description |
|---|---|---|
| `USE_MOCKS` | `true` | Toggle mock vs real repositories |
| `API_BASE_URL` | `https://api.mock.local/v1` | Backend base URL |

---

## Building for Release

```bash
# Android APK
flutter build apk --release

# Android App Bundle (for Play Store)
flutter build appbundle --release

# Web
flutter build web --release

# Windows
flutter build windows --release

# macOS
flutter build macos --release

# Linux
flutter build linux --release
```

> **Note:** Android release builds currently use the debug signing configuration. Replace with a production keystore before publishing to app stores.

---

## Project Structure

```
lib/
  main.dart                        # Entry point — ProviderScope wrapper
  app/
    app.dart                       # MaterialApp.router
    router.dart                    # go_router routes + RBAC redirects + Dashboard
    theme.dart                     # AppTheme (light/dark), AppSpacing, AppShapes
    env.dart                       # Env.baseUrl, Env.isMock
  core/
    network/                       # Dio client, interceptors, API envelope, Result, AppException
    auth/                          # AuthState, AuthController, TokenStorage
    rbac/                          # Permission constants, RbacService, PermissionGuard
    generic_crud/                  # CrudListVM/Screen, CrudFormVM/Screen, ColumnSpec
    widgets/                       # Shared UI components
  features/
    auth/                          # Login screen
    seed_crm/                      # Seed CRM module
    manufacturing_hrm/             # Manufacturing HRM module
    dental_inventory/              # Dental Inventory module
    hospital_billing/              # Hospital Billing module
    industrial_accounting/         # Industrial Accounting module
    diagnostic_admin/              # Diagnostic Admin module
    garment_pos/                   # Garment POS module
  shared/
    domain/                        # Money, Address, CustomerRef
```

---

## Architecture

The project follows strict **MVVM** layering:

```
View (Screen)
  -> ViewModel (Riverpod AsyncNotifier)
    -> Repository (Real/Mock, returns Result<T, AppException>)
      -> ApiService (Retrofit interface)
        -> Dio (with interceptors)
```

- **State management:** Riverpod 2 exclusively. No ChangeNotifier, Bloc, GetX, or service locators.
- **Models:** Freezed + json_serializable. All DTOs are typed; no `Map<String, dynamic>` in UI/ViewModel code.
- **Networking:** Dio + Retrofit with typed interfaces. Direct `dio.get/post()` calls are banned outside infrastructure code.
- **Routing:** go_router with a central redirect callback enforcing authentication and RBAC.
- **Error handling:** All repositories return `Result<T, AppException>`. Exceptions are never thrown across repository boundaries.

---

## Networking & Interceptors

Interceptor chain (in order):

1. **LogInterceptor** — request/response logging in debug mode only
2. **AuthInterceptor** — adds `Authorization: Bearer <token>` to non-auth requests
3. **RefreshInterceptor** — handles 401s using a `Completer` to prevent concurrent refresh storms; replays failed requests with fresh token; logs out if refresh fails
4. **TenantInterceptor** — adds `X-Business-Id`, `X-Branch-Id`, `Accept-Language`, `X-Time-Zone`
5. **IdempotencyInterceptor** — adds `Idempotency-Key: <uuid-v4>` for POS/billing/accounting mutating requests
6. **ErrorInterceptor** — maps backend envelopes and HTTP errors into typed `AppException`

API envelope contract:

```json
// Success
{ "success": true, "data": {}, "meta": { "page": 1, "pageSize": 20, "total": 134, "hasMore": true } }

// Error
{ "success": false, "error": { "code": "INSUFFICIENT_STOCK", "message": "...", "fieldErrors": {}, "traceId": "abc-123" } }
```

---

## Authentication & RBAC

- **Token storage:** `flutter_secure_storage` stores `access_token` and `refresh_token`.
- **Auth states:** `AuthInitial` → `Authenticated` → `Unauthenticated`.
- **Session restore on cold start:** NOT IMPLEMENTED — the app starts in `AuthInitial` and requires login every launch. This is a known limitation.
- **Permission format:** `module.resource.action` (e.g., `seed_crm.distributor.view`).
- **Enforcement:** Route-level via redirect callback; UI-level via `PermissionGuard` widget and `rbac.can()` checks.

### Permission Constants

| Module | View | Create | Edit |
|---|---|---|---|
| Seed CRM | `seed_crm.distributor.view` | `seed_crm.distributor.create` | `seed_crm.distributor.edit` |
| Manufacturing HRM | `mfg_hrm.worker.view` | `mfg_hrm.worker.create` | `mfg_hrm.worker.edit` |
| Dental Inventory | `dental_inv.supply.view` | `dental_inv.supply.create` | `dental_inv.supply.edit` |
| Hospital Billing | `hosp_bill.patient_bill.view` | `hosp_bill.patient_bill.create` | `hosp_bill.patient_bill.edit` |
| Industrial Accounting | `ind_acct.expense.view` | `ind_acct.expense.create` | `ind_acct.expense.edit` |
| Diagnostic Admin | `diag_admin.lab_center.view` | `diag_admin.lab_center.create` | `diag_admin.lab_center.edit` |
| Garment POS | `garment_pos.terminal.view` | `garment_pos.sale.create` | `garment_pos.sale.view` / `garment_pos.sale.refund` |

---

## Mock vs Real Backend

Every module repository has both a `Real*Repository` (uses Retrofit/Dio) and a `Mock*Repository` (in-memory data with simulated delays).

- **Default:** runs against mock repositories (no network required).
- **Toggle:** `--dart-define=USE_MOCKS=false` switches all modules to real repositories.
- **Base URL:** `--dart-define=API_BASE_URL=https://your-api.example.com/v1`

The mock login screen (`features/auth/login_screen.dart`) grants all 21 permissions for testing.

---

## Code Generation

Generated files must not be hand-edited. Run after any change to models, providers, Retrofit APIs, or Freezed classes:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Watch mode for active development:

```bash
flutter pub run build_runner watch --delete-conflicting-outputs
```

Generated suffixes: `.freezed.dart`, `.g.dart`

---

## Testing

- `test/widget_test.dart` is the **default Flutter template** and will **fail to compile** — it imports `package:all_in_one_business_app/main.dart` (wrong package name) and references `MyApp()` (non-existent class).
- **No unit tests or widget tests have been written yet.**
- Testing dependencies (`flutter_test`, `flutter_lints`) are present but unused.

To fix the broken test, replace it with a test that imports `package:enterprise_app/main.dart` and uses `ProviderScope` + `EnterpriseApp()`.

---

## Known Issues & Limitations

1. **Session restore:** The app does not restore authentication on cold start. Users must log in every time.
2. **Broken test file:** `test/widget_test.dart` references the wrong package and a non-existent `MyApp` class.
3. **Orphaned MainActivity:** `android/app/src/main/kotlin/com/example/enterprise_app/MainActivity.kt` has a stale package name. The actual manifest uses `com.example.all_in_one_business_app`.
4. **Android signing:** Release builds use debug signing. Add a production keystore before publishing.
5. **Field-level validation:** Backend validation errors display as generic messages. Mapping to individual form fields is future work.
6. **No offline support:** No local database, caching, or sync workers.
7. **No CI/CD:** No GitHub Actions, Fastlane, or automated pipelines configured.
8. **SDK versions:** `minSdk`, `targetSdk`, and `compileSdk` are delegated to Flutter defaults (typically 21/35/35 on Flutter 3.44.9) and are not explicitly pinned in `android/app/build.gradle.kts`.

---

## Common Commands

| Task | Command |
|---|---|
| Install dependencies | `flutter pub get` |
| Run code generation | `flutter pub run build_runner build --delete-conflicting-outputs` |
| Run (mock) | `flutter run` |
| Run (real backend) | `flutter run --dart-define=USE_MOCKS=false --dart-define=API_BASE_URL=https://...` |
| Lint | `flutter analyze` |
| Build APK | `flutter build apk --release` |
| Build App Bundle | `flutter build appbundle --release` |
| Clean | `flutter clean` |

---

## Troubleshooting

- **Codegen errors:** Run `flutter clean && flutter pub get && flutter pub run build_runner build --delete-conflicting-outputs`
- **401 loop:** Check token refresh flow, `/auth/refresh` endpoint response format, and `TokenStorage`.
- **403 forbidden:** Check `_requiredPermissionFor` mapping in `app/router.dart` and mock login permissions in `features/auth/login_screen.dart`.
- **List not loading:** Check repository provider, mock/real toggle, Retrofit endpoint URL, and API envelope format.
- **Form save fails silently:** Ensure `onSubmit` is awaited, repository returns `Result`, and backend validation is checked.

---

## Handover Checklist

Before handing over the project, verify:

- [ ] `flutter pub get` completes successfully
- [ ] `flutter pub run build_runner build --delete-conflicting-outputs` completes without errors
- [ ] `flutter analyze` shows no errors
- [ ] App launches and the login screen appears
- [ ] Mock login works and the dashboard shows all 7 modules
- [ ] At least one module list screen loads with mock data
- [ ] Create form works for at least one module
- [ ] Edit form works for at least one module
- [ ] Navigation between list → create → edit → back works
- [ ] Permission-based hiding works (remove a permission from mock login and verify the module disappears)
- [ ] POS terminal loads, cart add/increment/decrement works, checkout completes
- [ ] Real backend is reachable with `--dart-define=USE_MOCKS=false --dart-define=API_BASE_URL=...`
- [ ] Android release build completes
- [ ] Broken `test/widget_test.dart` is fixed or removed

---

## Extension Points

### Adding a New Entity to an Existing Module

1. Create a Freezed model in `features/<module>/models/`.
2. Add Retrofit endpoints to the existing module API file.
3. Extend the repository (real + mock) with new methods returning `Result`.
4. Add list/form ViewModels extending `CrudListVM` / `CrudFormVM`.
5. Add permission constants in `core/rbac/permission.dart`.
6. Add routes and update `_requiredPermissionFor` in `app/router.dart`.
7. Add screens using `CrudListScreen` / `CrudFormScreen`.
8. Update mock login permissions in `features/auth/login_screen.dart`.
9. Run code generation.

### Adding a New Module

1. Create `features/<module>/` with `models/`, `<module>_api.dart`, `<module>_repository.dart`, `<module>_vm.dart`, `<module>_screens.dart`.
2. Follow the same MVVM + generic CRUD pattern as existing modules.
3. Add routes, permissions, and a dashboard tile.
4. Update mock login.
5. Run code generation.

### Adding a Custom Screen (Non-CRUD)

Use custom screens only when UI is genuinely not CRUD (e.g., POS terminal, Kanban board, analytics dashboard). Even then, reuse the repository pattern, Riverpod ViewModels, `AppAsyncView`, shared widgets, and permission checks.

---

## Important Files Quick Locator

| Task | File |
|---|---|
| App entry | `lib/main.dart` |
| Material app | `lib/app/app.dart` |
| Routes + RBAC | `lib/app/router.dart` |
| Theme | `lib/app/theme.dart` |
| Environment flags | `lib/app/env.dart` |
| Dio client | `lib/core/network/api_client.dart` |
| Interceptors | `lib/core/network/interceptors.dart` |
| API envelope | `lib/core/network/api_response.dart` |
| Result type | `lib/core/network/api_result.dart` |
| AppException | `lib/core/network/api_exception.dart` |
| Auth state + controller | `lib/core/auth/auth_state.dart`, `lib/core/auth/auth_controller.dart` |
| Token storage | `lib/core/auth/token_storage.dart` |
| Permissions | `lib/core/rbac/permission.dart` |
| RBAC service | `lib/core/rbac/rbac_service.dart` |
| Permission guard widget | `lib/core/rbac/permission_guard.dart` |
| Generic CRUD list | `lib/core/generic_crud/crud_list_screen.dart`, `crud_list_vm.dart` |
| Generic CRUD form | `lib/core/generic_crud/crud_form_screen.dart`, `crud_form_vm.dart` |
| Login screen | `lib/features/auth/login_screen.dart` |

---

## Detailed Architecture Reference

For deep-dive documentation on networking internals, generic CRUD internals, widget APIs, module implementation examples, AI agent implementation guide, banned patterns, and definition of done, see:

**[docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)**
