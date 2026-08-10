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
```md
# Enterprise Business Suite — Flutter Frontend

> **Single-binary enterprise Flutter frontend** combining seven modules:
> **CRM, POS, HRM, Accounting, Billing, Inventory Management, and Business Management**.
>
> This repository contains **frontend only**. The backend API is being built separately.
> The app is currently designed to run fully against **mock repositories** and can later be swapped to real APIs with **zero UI changes**.

---

## 1. Project Purpose

This app is a role-based enterprise suite. One Flutter binary hosts multiple business modules. Access is controlled by **permission strings**, not role names.

The backend owns all business logic. The frontend is responsible for:

- authenticated session handling,
- role-based navigation and UI visibility,
- typed API integration,
- generic CRUD screens,
- POS-specific terminal/cart/checkout flow,
- consistent error handling,
- consistent loading/empty/retry states.

---

## 2. Non-Negotiable Architecture Constraints

Any future implementation must follow these rules.

### 2.1 Architecture

Use strict MVVM layering:

```txt
View
  -> ViewModel
    -> Repository
      -> ApiService / Retrofit
        -> ApiClient / Dio
```

Do **not** create:

- `domain/`
- `usecases/`
- interactors
- abstract repository interfaces with only one implementation
- unnecessary abstraction layers

Repositories are thin concrete classes.

---

### 2.2 State Management

Use **Riverpod 2**.

Preferred patterns:

- `AsyncNotifier`
- `Notifier`
- `riverpod_generator` where practical
- manual Riverpod providers where generic base classes require it

Do **not** use:

- `Provider + ChangeNotifier`
- Bloc
- GetX
- `setState` for screen-level data state

Local ephemeral UI state may use minimal local controllers, but data-driven screen state must live in Riverpod.

---

### 2.3 Networking

Use:

- `Dio`
- `Retrofit`
- `retrofit_generator`

Every module endpoint must be defined as a typed Retrofit method.

Do **not** call:

```dart
dio.get(...)
dio.post(...)
```

directly from repositories or ViewModels.

The only intentional infrastructure exception is token refresh inside `AuthController`, which uses a clean Dio instance to avoid interceptor loops. If future auth endpoints are added, prefer creating a typed auth API where possible.

---

### 2.4 Models

Use:

- `freezed`
- `json_serializable`

Every DTO/domain model must be typed.

Do **not** use:

```dart
Map<String, dynamic>
```

as a model type in UI or ViewModel code.

Maps are allowed only during raw JSON decode/mapping inside generated code or low-level network parsing.

---

### 2.5 Routing

Use:

- `go_router`

Route access is enforced through a central redirect callback using permission strings.

---

### 2.6 Dependency Injection

Use **Riverpod providers only**.

Do **not** add:

- `get_it`
- `injectable`
- service locators

---

### 2.7 Repository Return Type

Repositories must return:

```dart
Result<T, AppException>
```

Never throw raw exceptions across repository boundaries into ViewModels.

---

### 2.8 One API and Repository per Module

Correct:

```dart
CrmApi
CrmRepository
```

Wrong:

```dart
LeadApi
ContactApi
DealApi
```

A module repository can contain multiple entity methods.

Example:

```dart
CrmRepository.getLeads()
CrmRepository.getContacts()
CrmRepository.getDeals()
```

---

### 2.9 Generic CRUD

Use generic CRUD components for standard list/form screens.

Core files:

```txt
core/generic_crud/
  crud_list_screen.dart
  crud_list_vm.dart
  crud_form_screen.dart
  crud_form_vm.dart
  column_spec.dart
  field_spec.dart
```

Do **not** hand-copy list/form screens per module unless the screen is genuinely custom, such as POS terminal.

---

### 2.10 RBAC

Use permission strings:

```txt
module.resource.action
```

Examples:

```txt
crm.lead.create
pos.sale.refund
hrm.employee.edit
accounting.expense.view
```

Do **not** hardcode role-name checks like:

```dart
if (role == 'admin')
```

Always use:

```dart
rbac.can(Permission.crmLeadCreate)
```

---

### 2.11 Explicitly Out of Scope

Do **not** add without explicit approval:

- offline database: Drift/Hive/Isar
- WebSocket / realtime channels
- `reactive_forms`
- local caching DB
- background sync workers

---

## 3. Technology Stack

| Concern | Technology |
|---|---|
| Framework | Flutter |
| State | Riverpod 2 |
| Codegen State | `riverpod_generator` |
| Networking | Dio |
| API Interfaces | Retrofit |
| Models | Freezed + json_serializable |
| Routing | go_router |
| Secure Token Storage | flutter_secure_storage |
| Date formatting | intl |
| Idempotency Key | uuid |

---

## 4. High-Level Data Flow

```txt
User interacts with View
        |
        v
View watches Riverpod provider
        |
        v
User action calls ViewModel method
        |
        v
ViewModel calls Repository
        |
        v
Repository calls Retrofit API
        |
        v
Dio interceptors add auth, tenant, idempotency, error mapping
        |
        v
Backend returns envelope
        |
        v
Repository returns Result<T, AppException>
        |
        v
ViewModel updates AsyncValue state
        |
        v
View renders loading/error/data via AppAsyncView
```

---

## 5. Folder Structure

```txt
lib/
  main.dart
  app/
    app.dart
    router.dart
    theme.dart
    env.dart

  core/
    network/
      api_client.dart
      interceptors.dart
      api_result.dart
      api_exception.dart
      api_response.dart
      paged_result.dart

    auth/
      auth_state.dart
      auth_controller.dart
      token_storage.dart

    rbac/
      permission.dart
      rbac_service.dart
      permission_guard.dart

    generic_crud/
      crud_list_screen.dart
      crud_list_vm.dart
      crud_form_screen.dart
      crud_form_vm.dart
      column_spec.dart
      field_spec.dart

    widgets/
      app_scaffold.dart
      app_async_view.dart
      app_data_table.dart
      app_button.dart
      app_text_field.dart
      app_dropdown.dart
      money_text.dart
      status_chip.dart
      confirm_dialog.dart

  features/
    auth/
      login_screen.dart

    crm/
      models/
        lead.dart
      crm_api.dart
      crm_repository.dart
      crm_vm.dart
      crm_screens.dart

    hrm/
      models/
        employee.dart
      hrm_api.dart
      hrm_repository.dart
      hrm_vm.dart
      hrm_screens.dart

    inventory/
      models/
        product.dart
      inventory_api.dart
      inventory_repository.dart
      inventory_vm.dart
      inventory_screens.dart

    billing/
      models/
        invoice.dart
      billing_api.dart
      billing_repository.dart
      billing_vm.dart
      billing_screens.dart

    accounting/
      models/
        expense.dart
      accounting_api.dart
      accounting_repository.dart
      accounting_vm.dart
      accounting_screens.dart

    business/
      models/
        branch.dart
      business_api.dart
      business_repository.dart
      business_vm.dart
      business_screens.dart

    pos/
      models/
        pos_models.dart
      pos_api.dart
      pos_repository.dart
      pos_vm.dart
      pos_screens.dart

  shared/
    domain/
      money.dart
      address.dart
      customer_ref.dart
```

---

## 6. Entry Point and App Bootstrap

### `lib/main.dart`

Creates the root `ProviderScope` and starts the app.

```dart
runApp(const ProviderScope(child: EnterpriseApp()));
```

### `lib/app/app.dart`

Builds:

```dart
MaterialApp.router
```

Uses:

- `routerProvider`
- `AppTheme.light`
- `AppTheme.dark`

### `lib/app/env.dart`

Environment configuration.

Important values:

```dart
Env.baseUrl
Env.isMock
```

Configured through Dart defines:

```bash
--dart-define=API_BASE_URL=https://api.example.com/v1
--dart-define=USE_MOCKS=false
```

Default:

```dart
baseUrl = https://api.mock.local/v1
isMock = true
```

---

## 7. Running the Project

### Install dependencies

```bash
flutter pub get
```

### Run code generation

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Or watch mode:

```bash
flutter pub run build_runner watch --delete-conflicting-outputs
```

### Run mocked app

```bash
flutter run
```

### Run against real backend

```bash
flutter run \
  --dart-define=USE_MOCKS=false \
  --dart-define=API_BASE_URL=https://your-backend-url/v1
```

---

## 8. Code Generation

Generated files are not hand-edited.

Common generated file suffixes:

```txt
.freezed.dart
.g.dart
```

Retrofit generates API clients into:

```txt
*_api.g.dart
```

Riverpod generates providers into:

```txt
*.g.dart
```

If providers, models, or Retrofit interfaces change, rerun:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 9. Networking Layer

Located in:

```txt
lib/core/network/
```

---

### 9.1 API Client

File:

```txt
core/network/api_client.dart
```

Provides:

```dart
dioProvider
```

Creates Dio with:

- base URL from `Env.baseUrl`
- timeouts
- interceptor chain
- debug logging in debug mode only

---

### 9.2 Interceptor Chain

File:

```txt
core/network/interceptors.dart
```

Current interceptor order:

```txt
LogInterceptor
AuthInterceptor
RefreshInterceptor
TenantInterceptor
IdempotencyInterceptor
ErrorInterceptor
```

---

### 9.3 AuthInterceptor

Adds:

```http
Authorization: Bearer <access_token>
```

Skips auth endpoints.

---

### 9.4 RefreshInterceptor

Handles 401 responses.

Responsibilities:

- detects 401
- prevents concurrent refresh storms using a `Completer`
- calls `AuthController.refreshToken()`
- replays failed request with refreshed token
- logs out if refresh fails

Important behavior:

- only one refresh request is active at a time
- queued 401 requests wait for refresh result
- if refresh fails, app state becomes unauthenticated
- router redirects to `/login`

---

### 9.5 TenantInterceptor

Adds headers on every request:

```http
X-Business-Id
X-Branch-Id
Accept-Language
X-Time-Zone
```

Business and branch IDs come from `AuthState.authenticated`.

---

### 9.6 IdempotencyInterceptor

Adds:

```http
Idempotency-Key: <uuid-v4>
```

Only for mutating methods:

```txt
POST
PUT
PATCH
```

Only for modules:

```txt
/pos
/billing
/accounting
```

---

### 9.7 ErrorInterceptor

Maps backend errors and HTTP errors into typed `AppException`.

It also handles success envelopes where:

```json
{
  "success": false
}
```

is returned.

---

## 10. API Envelope Contract

The backend is assumed to use this envelope.

### Success

```json
{
  "success": true,
  "data": {},
  "meta": {
    "page": 1,
    "pageSize": 20,
    "total": 134,
    "hasMore": true
  }
}
```

For list endpoints, `data` is an array.

For object endpoints, `data` is an object.

### Error

```json
{
  "success": false,
  "error": {
    "code": "INSUFFICIENT_STOCK",
    "message": "Human readable message",
    "fieldErrors": {
      "field": "message"
    },
    "traceId": "abc-123"
  }
}
```

---

## 11. API Response Models

### `ApiResponse<T>`

File:

```txt
core/network/api_response.dart
```

Represents backend envelope.

```dart
ApiResponse<T>
```

Contains:

```dart
bool success
T data
PagedMeta? meta
```

### `PagedMeta`

Contains:

```dart
page
pageSize
total
hasMore
```

### `PagedResult<T>`

File:

```txt
core/network/paged_result.dart
```

ViewModel-facing pagination model.

Contains:

```dart
items
page
pageSize
total
hasMore
```

Important method:

```dart
append(PagedResult<T> next)
```

Used by infinite scroll/load more.

---

## 12. Error Handling

### `AppException`

File:

```txt
core/network/api_exception.dart
```

Sealed typed exceptions:

```dart
AppException.network
AppException.timeout
AppException.unauthorized
AppException.forbidden
AppException.notFound
AppException.validation
AppException.businessRule
AppException.server
AppException.unexpected
```

### Helper

```dart
toAppException(Object error)
```

Converts unknown errors into `AppException`.

### User Message

Extension:

```dart
AppExceptionMessage.userMessage
```

Used by SnackBars and error views.

---

## 13. Result Type

File:

```txt
core/network/api_result.dart
```

Minimal sealed Result:

```dart
Result<T, AppException>
Success<T, AppException>
Failure<T, AppException>
```

Important properties:

```dart
isSuccess
isFailure
data
error
```

Important method:

```dart
fold(
  onFailure,
  onSuccess,
)
```

Repositories must return this type.

---

## 14. Authentication

Located in:

```txt
lib/core/auth/
```

---

### 14.1 AuthState

File:

```txt
core/auth/auth_state.dart
```

States:

```dart
AuthInitial
Authenticated
Unauthenticated
```

`Authenticated` contains:

```dart
token
refreshToken
permissions
businessId
branchId
```

Also contains:

```dart
AuthTokens
```

Used for refresh response parsing.

---

### 14.2 TokenStorage

File:

```txt
core/auth/token_storage.dart
```

Uses `flutter_secure_storage`.

Stores:

```txt
access_token
refresh_token
```

Only tokens should be stored here.

---

### 14.3 AuthController

File:

```txt
core/auth/auth_controller.dart
```

Provider:

```dart
authControllerProvider
```

Methods:

```dart
login(...)
refreshToken()
logout()
```

Current mock login stores mock tokens and sets permissions.

Real refresh flow:

1. read current refresh token
2. POST `/auth/refresh`
3. parse tokens
4. save tokens
5. update `AuthState`

If refresh fails:

```dart
logout()
```

---

## 15. RBAC

Located in:

```txt
lib/core/rbac/
```

---

### 15.1 Permissions

File:

```txt
core/rbac/permission.dart
```

Contains constants.

Examples:

```dart
Permission.crmLeadView
Permission.crmLeadCreate
Permission.crmLeadEdit
Permission.posSaleCreate
Permission.posSalesView
Permission.posSaleRefund
```

Convention:

```txt
module.resource.action
```

---

### 15.2 RbacService

File:

```txt
core/rbac/rbac_service.dart
```

Simple permission checker:

```dart
bool can(String permission)
```

---

### 15.3 rbacServiceProvider

File:

```txt
core/rbac/permission_guard.dart
```

Provider:

```dart
rbacServiceProvider
```

Derived from current `AuthState`.

If unauthenticated:

```dart
permissions = []
```

---

### 15.4 PermissionGuard Widget

File:

```txt
core/rbac/permission_guard.dart
```

Usage:

```dart
PermissionGuard(
  permission: Permission.crmLeadCreate,
  child: SomeButton(),
)
```

Optional fallback:

```dart
fallback: SizedBox.shrink()
```

---

## 16. Routing

File:

```txt
lib/app/router.dart
```

Provider:

```dart
routerProvider
```

Uses `go_router`.

---

### 16.1 Root Routes

```txt
/login
/
/forbidden
```

---

### 16.2 Module Routes

CRM:

```txt
/crm/leads
/crm/leads/new
/crm/leads/:id
```

HRM:

```txt
/hrm/employees
/hrm/employees/new
/hrm/employees/:id
```

Inventory:

```txt
/inventory/products
/inventory/products/new
/inventory/products/:id
```

Billing:

```txt
/billing/invoices
/billing/invoices/new
/billing/invoices/:id
```

Accounting:

```txt
/accounting/expenses
/accounting/expenses/new
/accounting/expenses/:id
```

Business:

```txt
/business/branches
/business/branches/new
/business/branches/:id
```

POS:

```txt
/pos
/pos/history
```

---

### 16.3 Route RBAC

Route permissions are resolved by:

```dart
_requiredPermissionFor(String location)
```

Rules:

- list routes require `view`
- `/new` routes require `create`
- `/:id` routes require `edit`

Examples:

```txt
/crm/leads             -> crm.lead.view
/crm/leads/new         -> crm.lead.create
/crm/leads/123         -> crm.lead.edit
/pos                   -> pos.terminal.view
/pos/history           -> pos.sale.view
```

If permission missing:

```txt
redirect -> /forbidden
```

---

### 16.4 Dashboard

The dashboard is implemented inside:

```txt
lib/app/router.dart
```

Class:

```dart
ModuleDashboardScreen
```

It lists only modules the current user can access.

---

## 17. Generic CRUD System

Located in:

```txt
lib/core/generic_crud/
```

This is the primary pattern for standard module screens.

---

### 17.1 CrudListVM

File:

```txt
crud_list_vm.dart
```

Base class:

```dart
abstract class CrudListVM<T> extends AutoDisposeAsyncNotifier<PagedResult<T>>
```

Subclasses must implement:

```dart
Future<Result<PagedResult<T>, AppException>> fetchPage(
  int page, {
  String? search,
});
```

Provides:

```dart
build()
refresh()
search(String query)
loadMore()
```

---

### 17.2 CrudListScreen

File:

```txt
crud_list_screen.dart
```

Generic list UI.

Accepts:

```dart
provider
columns
rowKey
onRowTap
onCreate
searchable
title
```

Features:

- debounced search
- pagination/load more
- empty state
- error retry
- floating create button

---

### 17.3 CrudFormVM

File:

```txt
crud_form_vm.dart
```

Base class:

```dart
abstract class CrudFormVM<T> extends AutoDisposeFamilyAsyncNotifier<T?, String>
```

Subclasses must implement:

```dart
fetchItem(String id)
saveItem(T item)
```

Optional override:

```dart
emptyItem
```

Provides:

```dart
save(T item)
```

`save` returns:

```dart
Future<Result<T, AppException>>
```

It preserves previous form state during save and shows errors without losing user input.

---

### 17.4 CrudFormScreen

File:

```txt
crud_form_screen.dart
```

Generic form wrapper.

Accepts:

```dart
provider
id
title
builder
```

Builder signature:

```dart
Widget Function(
  BuildContext context,
  T? item,
  Future<Result<T, AppException>> Function(T) onSubmit,
)
```

Recommended submit pattern:

```dart
final result = await onSubmit(updatedItem);

if (result.isSuccess && mounted) {
  context.pop();
}
```

---

### 17.5 ColumnSpec

File:

```txt
column_spec.dart
```

Defines list columns.

Example:

```dart
ColumnSpec('Name', (Lead lead) => lead.name)
```

---

### 17.6 FieldSpec

File:

```txt
field_spec.dart
```

Reserved for future dynamic form generation.

Currently not heavily used because forms are explicitly built for clarity.

---

## 18. Module Pattern

Every non-POS module follows the same file pattern.

Example module:

```txt
features/crm/
  models/lead.dart
  crm_api.dart
  crm_repository.dart
  crm_vm.dart
  crm_screens.dart
```

---

## 19. Module Implementation Example: CRM Leads

### Model

File:

```txt
features/crm/models/lead.dart
```

Freezed model:

```dart
Lead
```

Fields:

```dart
id
name
company
stage
email
```

---

### API

File:

```txt
features/crm/crm_api.dart
```

Retrofit interface:

```dart
CrmApi
```

Endpoints:

```txt
GET    /crm/leads
GET    /crm/leads/{id}
POST   /crm/leads
PUT    /crm/leads/{id}
DELETE /crm/leads/{id}
```

---

### Repository

File:

```txt
features/crm/crm_repository.dart
```

Contains:

```dart
CrmRepository
RealCrmRepository
MockCrmRepository
crmRepositoryProvider
```

Provider logic:

```dart
if (Env.isMock) return MockCrmRepository();
return RealCrmRepository(ref.read(dioProvider));
```

Repository methods return:

```dart
Result<PagedResult<Lead>, AppException>
Result<Lead, AppException>
```

---

### ViewModel

File:

```txt
features/crm/crm_vm.dart
```

List ViewModel:

```dart
LeadsListVM extends CrudListVM<Lead>
```

Provider:

```dart
leadsListProvider
```

Form ViewModel:

```dart
LeadFormVM extends CrudFormVM<Lead>
```

Provider:

```dart
leadFormProvider
```

`leadFormProvider` is a family provider:

```dart
leadFormProvider(id)
```

---

### Screens

File:

```txt
features/crm/crm_screens.dart
```

Screens:

```dart
LeadsListScreen
LeadFormScreen
```

List screen uses:

```dart
CrudListScreen<Lead>
```

Form screen uses:

```dart
CrudFormScreen<Lead>
```

---

## 20. Current Module Catalog

---

### 20.1 CRM

Folder:

```txt
features/crm/
```

Entity:

```txt
Lead
```

Routes:

```txt
/crm/leads
/crm/leads/new
/crm/leads/:id
```

Permissions:

```txt
crm.lead.view
crm.lead.create
crm.lead.edit
```

Providers:

```dart
crmRepositoryProvider
leadsListProvider
leadFormProvider
```

---

### 20.2 HRM

Folder:

```txt
features/hrm/
```

Entity:

```txt
Employee
```

Routes:

```txt
/hrm/employees
/hrm/employees/new
/hrm/employees/:id
```

Permissions:

```txt
hrm.employee.view
hrm.employee.create
hrm.employee.edit
```

Providers:

```dart
hrmRepositoryProvider
employeesListProvider
employeeFormProvider
```

---

### 20.3 Inventory

Folder:

```txt
features/inventory/
```

Entity:

```txt
Product
```

Routes:

```txt
/inventory/products
/inventory/products/new
/inventory/products/:id
```

Permissions:

```txt
inventory.product.view
inventory.product.create
inventory.product.edit
```

Providers:

```dart
inventoryRepositoryProvider
productsListProvider
productFormProvider
```

---

### 20.4 Billing

Folder:

```txt
features/billing/
```

Entity:

```txt
Invoice
```

Routes:

```txt
/billing/invoices
/billing/invoices/new
/billing/invoices/:id
```

Permissions:

```txt
billing.invoice.view
billing.invoice.create
billing.invoice.edit
```

Providers:

```dart
billingRepositoryProvider
invoicesListProvider
invoiceFormProvider
```

---

### 20.5 Accounting

Folder:

```txt
features/accounting/
```

Entity:

```txt
Expense
```

Routes:

```txt
/accounting/expenses
/accounting/expenses/new
/accounting/expenses/:id
```

Permissions:

```txt
accounting.expense.view
accounting.expense.create
accounting.expense.edit
```

Providers:

```dart
accountingRepositoryProvider
expensesListProvider
expenseFormProvider
```

---

### 20.6 Business Management

Folder:

```txt
features/business/
```

Entity:

```txt
Branch
```

Routes:

```txt
/business/branches
/business/branches/new
/business/branches/:id
```

Permissions:

```txt
business.branch.view
business.branch.create
business.branch.edit
```

Providers:

```dart
businessRepositoryProvider
branchesListProvider
branchFormProvider
```

---

## 21. POS Module

POS is intentionally custom and does **not** use generic CRUD for terminal/cart/checkout.

Sales history uses generic CRUD.

Folder:

```txt
features/pos/
```

Files:

```txt
models/pos_models.dart
pos_api.dart
pos_repository.dart
pos_vm.dart
pos_screens.dart
```

---

### 21.1 POS Models

File:

```txt
features/pos/models/pos_models.dart
```

Models:

```dart
PosProduct
CartItem
CheckoutLine
CheckoutRequest
OrderLine
PosOrder
```

---

### 21.2 POS API

File:

```txt
features/pos/pos_api.dart
```

Endpoints:

```txt
GET  /pos/products
GET  /pos/orders
POST /pos/checkout
```

---

### 21.3 POS Repository

File:

```txt
features/pos/pos_repository.dart
```

Contains:

```dart
PosRepository
RealPosRepository
MockPosRepository
posRepositoryProvider
```

Methods:

```dart
getProducts()
getOrders(page, search)
checkout(items, paymentMethod)
```

Checkout returns backend-authoritative order total.

---

### 21.4 POS ViewModels

File:

```txt
features/pos/pos_vm.dart
```

Providers:

```dart
posCatalogProvider
posCartProvider
posPaymentMethodProvider
posCheckoutProvider
posReceiptProvider
posSalesListProvider
```

#### posCatalogProvider

Loads POS product grid.

#### posCartProvider

Synchronous cart state:

```dart
List<CartItem>
```

Methods:

```dart
add(product)
increment(productId)
decrement(productId)
remove(productId)
clear()
```

#### posPaymentMethodProvider

Stores selected payment method.

Default:

```dart
cash
```

#### posCheckoutProvider

Async checkout state.

Method:

```dart
checkout(items, paymentMethod)
```

Returns:

```dart
Result<PosOrder, AppException>
```

On success:

- sets order state
- clears cart

#### posReceiptProvider

Controls receipt display inside cart sheet.

#### posSalesListProvider

Manual generic list provider:

```dart
CrudListVM<PosOrder>
```

Used by:

```dart
PosSalesHistoryScreen
```

---

### 21.5 POS Screens

File:

```txt
features/pos/pos_screens.dart
```

Main widgets:

```dart
PosTerminalScreen
PosProductCard
PosCartSheet
PosReceiptPane
PosReceiptContent
PosSalesHistoryScreen
```

Routes:

```txt
/pos
/pos/history
```

Permissions:

```txt
pos.terminal.view
pos.sale.create
pos.sale.view
pos.sale.refund
```

---

## 22. Shared Widgets

Located in:

```txt
lib/core/widgets/
```

---

### `AppScaffold`

Basic scaffold wrapper.

---

### `AppAsyncView`

Renders:

```dart
AsyncValue<T>
```

States:

- loading
- error with retry
- empty
- data

Handles `AppException.userMessage`.

---

### `AppDataTable`

Generic data table.

Features:

- horizontal scroll
- vertical scroll
- row tap
- load more button
- infinite scroll threshold

---

### `AppButton`

Standard button with loading state.

---

### `AppTextField`

Standard TextFormField wrapper.

---

### `AppDropdown`

Standard dropdown wrapper.

---

### `MoneyText`

Displays integer minor-unit money safely.

Example:

```dart
MoneyText(
  amountMinor: 12500,
  currency: 'USD',
)
```

Displays:

```txt
USD 125.00
```

Do not use floats for money.

---

### `StatusChip`

Displays status labels.

---

### `ConfirmDialog`

Reusable confirmation dialog.

Use for destructive actions.

---

## 23. Shared Domain Objects

Located in:

```txt
lib/shared/domain/
```

### Money

```dart
Money {
  int amountMinor
  String currency
}
```

Always use integer minor units.

Never:

```dart
double amount
```

---

### Address

Reusable address model.

---

### CustomerRef

Lightweight customer reference.

---

## 24. Money Rules

Backend and frontend must treat money as:

```json
{
  "amountMinor": 150000,
  "currency": "USD"
}
```

Rules:

- store as `int`
- transmit as `int`
- never compute authoritative totals client-side
- display backend-returned totals
- use `MoneyText` for display

---

## 25. Date Rules

Wire format:

```txt
ISO-8601 UTC
```

Example:

```txt
2026-02-13T18:30:00.000Z
```

Display rule:

- parse UTC
- convert to local time only for display

Safe helper pattern:

```dart
try {
  final local = DateTime.parse(isoUtc).toLocal();
  return DateFormat.yMMMd().add_jm().format(local);
} catch (_) {
  return isoUtc;
}
```

---

## 26. State Management Patterns

### Watching state

```dart
final state = ref.watch(someProvider);
```

### Triggering actions

```dart
ref.read(someProvider.notifier).someAction();
```

### Invalidating/refreshing

```dart
ref.invalidate(someProvider);
```

### AsyncValue rendering

Use:

```dart
AppAsyncView
```

Do not manually duplicate loading/error/data logic in every screen.

---

## 27. Repository Pattern

Every module repository should follow this shape.

```dart
abstract class SomeRepository {
  Future<Result<PagedResult<Model>, AppException>> getItems({
    required int page,
    String? search,
  });

  Future<Result<Model, AppException>> getItem(String id);

  Future<Result<Model, AppException>> saveItem(Model item);
}
```

Real repository:

```dart
class RealSomeRepository implements SomeRepository {
  final SomeApi _api;

  RealSomeRepository(Dio dio) : _api = SomeApi(dio);
}
```

Mock repository:

```dart
class MockSomeRepository implements SomeRepository {
  final List<Model> _items = [...];
}
```

Provider:

```dart
@riverpod
SomeRepository someRepository(SomeRepositoryRef ref) {
  if (Env.isMock) return MockSomeRepository();
  return RealSomeRepository(ref.read(dioProvider));
}
```

---

## 28. ViewModel Pattern

### List ViewModel

```dart
class ItemsListVM extends CrudListVM<Item> {
  @override
  Future<Result<PagedResult<Item>, AppException>> fetchPage(
    int page, {
    String? search,
  }) {
    return ref.read(someRepositoryProvider).getItems(
          page: page,
          search: search,
        );
  }
}

final itemsListProvider =
    AsyncNotifierProvider.autoDispose<CrudListVM<Item>, PagedResult<Item>>(
  ItemsListVM.new,
);
```

---

### Form ViewModel

```dart
class ItemFormVM extends CrudFormVM<Item> {
  @override
  Item get emptyItem => const Item(id: '');

  @override
  Future<Result<Item, AppException>> fetchItem(String id) {
    return ref.read(someRepositoryProvider).getItem(id);
  }

  @override
  Future<Result<Item, AppException>> saveItem(Item item) {
    return ref.read(someRepositoryProvider).saveItem(item);
  }
}

final itemFormProvider =
    AsyncNotifierProvider.autoDispose.family<CrudFormVM<Item>, Item?, String>(
  ItemFormVM.new,
);
```

---

## 29. Screen Pattern

### List Screen

```dart
class ItemsListScreen extends ConsumerWidget {
  const ItemsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canCreate =
        ref.watch(rbacServiceProvider).can(Permission.someItemCreate);

    return CrudListScreen<Item>(
      provider: itemsListProvider,
      title: 'Items',
      rowKey: (item) => item.id,
      columns: [
        ColumnSpec('Name', (item) => item.name),
      ],
      onRowTap: (item) => context.push('/items/${item.id}'),
      onCreate: canCreate ? () => context.push('/items/new') : null,
    );
  }
}
```

---

### Form Screen

Use:

```dart
CrudFormScreen<Item>
```

Important rules:

- initialize controllers only once
- await `onSubmit`
- pop only if `result.isSuccess`
- use create permission for new items
- use edit permission for existing items

---

## 30. Permissions Matrix

Current permission constants are in:

```txt
core/rbac/permission.dart
```

### CRM

```txt
crm.lead.view
crm.lead.create
crm.lead.edit
```

### HRM

```txt
hrm.employee.view
hrm.employee.create
hrm.employee.edit
```

### Inventory

```txt
inventory.product.view
inventory.product.create
inventory.product.edit
```

### Billing

```txt
billing.invoice.view
billing.invoice.create
billing.invoice.edit
```

### Accounting

```txt
accounting.expense.view
accounting.expense.create
accounting.expense.edit
```

### Business

```txt
business.branch.view
business.branch.create
business.branch.edit
```

### POS

```txt
pos.terminal.view
pos.sale.create
pos.sale.view
pos.sale.refund
```

---

## 31. Mocking Strategy

Mock repositories are in the same repository file as real repositories.

Example:

```dart
MockCrmRepository
MockHrmRepository
MockInventoryRepository
MockBillingRepository
MockAccountingRepository
MockBusinessRepository
MockPosRepository
```

Mock behavior:

- in-memory data
- simulated network delay
- pagination
- search
- create/update
- basic validation failures
- POS stock validation

Mock repositories must still return:

```dart
Result<T, AppException>
```

They must not throw raw exceptions.

---

## 32. Swapping Mock to Real Backend

There are two supported approaches.

### Approach 1: Environment flag

Set:

```bash
--dart-define=USE_MOCKS=false
```

Repository providers automatically use real repositories.

---

### Approach 2: Riverpod override

Useful for tests or preview environments.

```dart
ProviderScope(
  overrides: [
    crmRepositoryProvider.overrideWithValue(MockCrmRepository()),
  ],
  child: EnterpriseApp(),
)
```

---

## 33. How to Add a New Entity to an Existing Module

Example: add `Contact` to CRM.

### Step 1: Create model

File:

```txt
features/crm/models/contact.dart
```

Use Freezed.

---

### Step 2: Add endpoints to existing module API

File:

```txt
features/crm/crm_api.dart
```

Add:

```dart
@GET('/crm/contacts')
Future<ApiResponse<List<Contact>>> getContacts(...);

@GET('/crm/contacts/{id}')
Future<ApiResponse<Contact>> getContact(...);

@POST('/crm/contacts')
Future<ApiResponse<Contact>> createContact(...);

@PUT('/crm/contacts/{id}')
Future<ApiResponse<Contact>> updateContact(...);
```

Do **not** create `ContactApi`.

---

### Step 3: Extend repository

File:

```txt
features/crm/crm_repository.dart
```

Add methods to:

```dart
CrmRepository
RealCrmRepository
MockCrmRepository
```

Return `Result`.

---

### Step 4: Add ViewModels

File:

```txt
features/crm/crm_vm.dart
```

Add:

```dart
ContactsListVM extends CrudListVM<Contact>
ContactFormVM extends CrudFormVM<Contact>
```

Providers:

```dart
contactsListProvider
contactFormProvider
```

---

### Step 5: Add permissions

File:

```txt
core/rbac/permission.dart
```

Add:

```dart
crm.contact.view
crm.contact.create
crm.contact.edit
```

---

### Step 6: Add routes

File:

```txt
app/router.dart
```

Add:

```txt
/crm/contacts
/crm/contacts/new
/crm/contacts/:id
```

Update:

```dart
_requiredPermissionFor
```

---

### Step 7: Add screens

File:

```txt
features/crm/crm_screens.dart
```

Use:

```dart
CrudListScreen<Contact>
CrudFormScreen<Contact>
```

---

### Step 8: Update mock login permissions

File:

```txt
features/auth/login_screen.dart
```

Add new permissions to mock login.

---

### Step 9: Run codegen

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 34. How to Add a New Module

Example: add `Projects` module.

### Step 1: Create folder

```txt
features/projects/
  models/
  projects_api.dart
  projects_repository.dart
  projects_vm.dart
  projects_screens.dart
```

---

### Step 2: Create models

Example:

```txt
models/project.dart
```

---

### Step 3: Create Retrofit API

```txt
projects_api.dart
```

Use one API interface:

```dart
ProjectsApi
```

---

### Step 4: Create repository

```txt
projects_repository.dart
```

Include:

```dart
ProjectsRepository
RealProjectsRepository
MockProjectsRepository
projectsRepositoryProvider
```

---

### Step 5: create ViewModels

```txt
projects_vm.dart
```

Use generic CRUD base classes where possible.

---

### Step 6: Add permissions

```txt
projects.project.view
projects.project.create
projects.project.edit
```

---

### Step 7: Add routes

Update:

```txt
app/router.dart
```

Add route permission mapping.

---

### Step 8: Add dashboard tile

Update:

```dart
ModuleDashboardScreen
```

---

### Step 9: Add mock login permissions

Update:

```txt
features/auth/login_screen.dart
```

---

### Step 10: Run codegen

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 35. How to Add a Custom Screen

Use custom screens only when UI is genuinely not CRUD.

Examples:

- POS terminal
- Kanban board
- calendar
- ledger
- dashboard analytics
- report viewer

Rules:

- still use repository pattern
- still use Riverpod ViewModels
- still use shared widgets
- still use `AppAsyncView`
- still enforce permissions
- do not bypass typed repositories

---

## 36. How to Handle Validation Errors

Backend validation errors arrive as:

```dart
AppException.validation(fieldErrors)
```

Current generic behavior:

- error message is displayed via `AppException.userMessage`
- form remains visible after failed save

Future improvement:

- map `fieldErrors` to individual form fields

When implementing field-level errors:

1. keep backend field names identical to frontend field keys
2. do not invent client-side business logic
3. display backend message
4. preserve user input

---

## 37. How to Display Errors

Use:

```dart
AppException.userMessage
```

For full-screen async errors:

```dart
AppAsyncView
```

For form save errors:

```dart
ScaffoldMessenger.showSnackBar
```

Do not show raw stack traces to users.

---

## 38. How to Refresh Data

From UI:

```dart
ref.invalidate(provider);
```

For list VM:

```dart
ref.read(provider.notifier).refresh();
```

For search:

```dart
ref.read(provider.notifier).search(query);
```

For pagination:

```dart
ref.read(provider.notifier).loadMore();
```

---

## 39. Common Provider Names

### Core

```dart
dioProvider
authControllerProvider
tokenStorageProvider
rbacServiceProvider
routerProvider
```

### CRM

```dart
crmRepositoryProvider
leadsListProvider
leadFormProvider
```

### HRM

```dart
hrmRepositoryProvider
employeesListProvider
employeeFormProvider
```

### Inventory

```dart
inventoryRepositoryProvider
productsListProvider
productFormProvider
```

### Billing

```dart
billingRepositoryProvider
invoicesListProvider
invoiceFormProvider
```

### Accounting

```dart
accountingRepositoryProvider
expensesListProvider
expenseFormProvider
```

### Business

```dart
businessRepositoryProvider
branchesListProvider
branchFormProvider
```

### POS

```dart
posRepositoryProvider
posCatalogProvider
posCartProvider
posPaymentMethodProvider
posCheckoutProvider
posReceiptProvider
posSalesListProvider
```

---

## 40. Important Files Quick Locator

| Task | File |
|---|---|
| App entry | `lib/main.dart` |
| Material app | `lib/app/app.dart` |
| Routes | `lib/app/router.dart` |
| Theme | `lib/app/theme.dart` |
| Environment | `lib/app/env.dart` |
| Dio client | `lib/core/network/api_client.dart` |
| Interceptors | `lib/core/network/interceptors.dart` |
| API envelope | `lib/core/network/api_response.dart` |
| Pagination model | `lib/core/network/paged_result.dart` |
| Result type | `lib/core/network/api_result.dart` |
| Exceptions | `lib/core/network/api_exception.dart` |
| Auth state | `lib/core/auth/auth_state.dart` |
| Auth controller | `lib/core/auth/auth_controller.dart` |
| Token storage | `lib/core/auth/token_storage.dart` |
| Permissions | `lib/core/rbac/permission.dart` |
| RBAC service | `lib/core/rbac/rbac_service.dart` |
| Permission guard | `lib/core/rbac/permission_guard.dart` |
| Generic list screen | `lib/core/generic_crud/crud_list_screen.dart` |
| Generic list VM | `lib/core/generic_crud/crud_list_vm.dart` |
| Generic form screen | `lib/core/generic_crud/crud_form_screen.dart` |
| Generic form VM | `lib/core/generic_crud/crud_form_vm.dart` |
| Data table | `lib/core/widgets/app_data_table.dart` |
| Async view | `lib/core/widgets/app_async_view.dart` |
| Money display | `lib/core/widgets/money_text.dart` |
| POS models | `lib/features/pos/models/pos_models.dart` |
| POS API | `lib/features/pos/pos_api.dart` |
| POS repository | `lib/features/pos/pos_repository.dart` |
| POS VMs | `lib/features/pos/pos_vm.dart` |
| POS screens | `lib/features/pos/pos_screens.dart` |

---

## 41. Banned Patterns

Do not do any of the following:

### No raw JSON models in UI/ViewModel

Bad:

```dart
Map<String, dynamic> lead
```

Good:

```dart
Lead lead
```

---

### No direct Dio calls in repositories

Bad:

```dart
await dio.get('/crm/leads')
```

Good:

```dart
await _api.getLeads(page, pageSize)
```

---

### No role-name checks

Bad:

```dart
if (user.role == 'admin')
```

Good:

```dart
if (rbac.can(Permission.crmLeadCreate))
```

---

### No floating point money

Bad:

```dart
double total = 12.99;
```

Good:

```dart
int amountMinor = 1299;
```

---

### No unhandled repository exceptions

Bad:

```dart
throw Exception();
```

Good:

```dart
return Failure(AppException.unexpected('...'));
```

---

### No copied CRUD screens

Bad:

- `LeadsListScreen`
- `EmployeesListScreen`
- `ProductsListScreen`

each with duplicated table/search/pagination logic.

Good:

```dart
CrudListScreen<Lead>
CrudListScreen<Employee>
CrudListScreen<Product>
```

---

## 42. Known Limitations / Future Improvements

These are known and intentional current gaps.

### 42.1 Session restore

The app does not yet fully restore authenticated session from secure storage on cold start.

Future:

- read token
- call `/auth/me`
- restore permissions
- set `Authenticated`

---

### 42.2 Field-level validation mapping

Validation errors currently surface as messages.

Future:

- map `fieldErrors` to specific `TextFormField` validators

---

### 42.3 Auth refresh typed API

Token refresh currently uses a clean Dio call inside `AuthController` to avoid interceptor recursion.

Future:

- create dedicated typed `AuthApi` with separate Dio instance if required

---

### 42.4 Dynamic forms

`field_spec.dart` exists but is not fully used.

Future:

- dynamic form generation for highly configurable modules

---

### 42.5 POS offline queue

POS is currently online-only.

Do not add offline queue without approval.

---

## 43. Testing Guidance

### Unit tests

Test:

- repositories
- ViewModels
- permission logic
- pagination append logic
- money formatting
- date formatting

Mock:

- repositories for ViewModel tests
- Dio for repository tests

---

### Widget tests

Test:

- login redirect
- forbidden redirect
- CRUD list rendering
- form validation behavior
- POS cart interactions

Override providers:

```dart
ProviderScope(
  overrides: [
    crmRepositoryProvider.overrideWithValue(MockCrmRepository()),
  ],
  child: ...,
)
```

---

## 44. Debugging Checklist

If something is broken, check in this order:

### App shows login unexpectedly

- `authControllerProvider` state
- token refresh failure
- router redirect logic

---

### 401 loop

- `RefreshInterceptor`
- `AuthController.refreshToken`
- `/auth/refresh` response format
- token storage

---

### 403 forbidden

- missing permission in mock login
- `_requiredPermissionFor` mapping
- `rbacServiceProvider`

---

### List not loading

- repository provider
- mock/real toggle
- Retrofit endpoint
- `ApiResponse` envelope
- `PagedMeta`

---

### Form save fails silently

- ensure `onSubmit` result is awaited
- check SnackBar
- check repository returns `Result`
- check backend/mock validation

---

### Codegen errors

Run:

```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 45. AI Agent Implementation Guide

When modifying this project, follow this order.

### Step 1: Identify module

Locate:

```txt
features/<module>/
```

---

### Step 2: Identify entity

Check:

```txt
features/<module>/models/
```

---

### Step 3: Check API

Open:

```txt
features/<module>/<module>_api.dart
```

---

### Step 4: Check repository

Open:

```txt
features/<module>/<module>_repository.dart
```

Ensure methods return:

```dart
Result<T, AppException>
```

---

### Step 5: Check ViewModel

Open:

```txt
features/<module>/<module>_vm.dart
```

Use:

```dart
CrudListVM<T>
CrudFormVM<T>
```

where possible.

---

### Step 6: Check screen

Open:

```txt
features/<module>/<module>_screens.dart
```

Use:

```dart
CrudListScreen<T>
CrudFormScreen<T>
```

where possible.

---

### Step 7: Check route and permission

Open:

```txt
app/router.dart
core/rbac/permission.dart
```

---

### Step 8: Update mock login if needed

Open:

```txt
features/auth/login_screen.dart
```

---

### Step 9: Run codegen

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 46. AI Agent Decision Rules

When unsure, use these defaults.

### If screen is list/form

Use generic CRUD.

---

### If screen is highly custom

Build custom UI, but reuse:

- repository
- Riverpod ViewModel
- `AppAsyncView`
- shared widgets
- permission checks

---

### If backend rule is unclear

Do not compute business logic client-side.

Display backend result.

---

### If permission is unclear

Add a new permission string.

Do not check role names.

---

### If storage is needed

Use secure storage only for tokens unless explicitly approved.

---

### If offline capability seems needed

Stop and ask.

Do not implement offline DB.

---

## 47. Definition of Done for Future Features

A feature is complete only if:

- [ ] models are Freezed and typed
- [ ] endpoints exist in module Retrofit API
- [ ] repository returns `Result`
- [ ] mock repository supports feature
- [ ] ViewModel uses Riverpod
- [ ] UI uses shared widgets
- [ ] permissions are enforced at route level
- [ ] permissions are enforced in UI where appropriate
- [ ] loading/error/empty states handled
- [ ] money uses minor units
- [ ] dates parse safely
- [ ] codegen passes
- [ ] no banned patterns introduced

---

## 48. Project Status

Current implementation status:

| Area | Status |
|---|---|
| Core skeleton | Complete |
| Network interceptors | Complete |
| Typed exceptions | Complete |
| RBAC service | Complete |
| Route RBAC | Complete |
| Generic CRUD | Complete |
| CRM Leads | Complete |
| HRM Employees | Complete |
| Inventory Products | Complete |
| Billing Invoices | Complete |
| Accounting Expenses | Complete |
| Business Branches | Complete |
| POS Terminal | Complete |
| POS Cart | Complete |
| POS Checkout | Complete |
| POS Receipt | Complete |
| POS Sales History | Complete |
| Mock repositories | Complete |
| Real backend wiring | Ready via Env/repository providers |

---


```
