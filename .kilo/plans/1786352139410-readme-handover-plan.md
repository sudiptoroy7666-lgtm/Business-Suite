# Plan: Create Comprehensive Handover README.md

## Current State
- Existing `README.md` is 3,548 lines of architecture blueprint/implementation guide written for AI agents
- Describes generic module names (CRM/HRM/Inventory/Billing/Accounting/Business/POS) that do NOT match actual code
- Actual code uses industry-specific names: `seed_crm`, `manufacturing_hrm`, `dental_inventory`, `hospital_billing`, `industrial_accounting`, `diagnostic_admin`, `garment_pos`
- Missing: project overview, prerequisites, setup steps, build instructions, deployment notes, handover checklist, known issues

## Goal
Create a new `README.md` that serves as a complete project handover document. Preserve the existing architecture reference by moving it to `docs/ARCHITECTURE.md`.

## Tasks

### Task 1: Create `docs/` directory
- Create `docs/` at project root if not exists
- Move existing `README.md` to `docs/ARCHITECTURE.md`
- Update the moved file's internal references if any point to README.md (none currently do)

### Task 2: Write new `README.md`
Write a comprehensive handover README with the following sections:

#### 1. Project Overview
- App name: **Enterprise Business Suite**
- Dart package: `enterprise_app`
- Android namespace: `com.example.all_in_one_business_app`
- Description: Single-binary multi-module Flutter app hosting 7 industry-specific business modules with RBAC
- Current version: 1.0.0+1
- Platforms: Android, iOS, Web, Windows, macOS, Linux

#### 2. What This App Does
- Explicitly state the 7 industry modules and their business domains:
  - **Seed CRM**: Distributor lead management for seed/farm businesses
  - **Manufacturing HRM**: Factory worker management
  - **Dental Inventory**: Dental supply inventory with batch/expiry tracking
  - **Hospital Billing**: Patient billing with insurance and procedures
  - **Industrial Accounting**: Expense tracking with cost centers and asset tags
  - **Diagnostic Admin**: Lab center management with machine capacity
  - **Garment POS**: Point-of-sale terminal with variants, cart, checkout, and sales history
- Permission-based access control (RBAC) — backend-driven, frontend-enforced
- Currently runs fully on mock data; can be pointed at real backend via dart-define

#### 3. Technology Stack
| Layer | Technology | Version |
|---|---|---|
| Framework | Flutter | 3.44.9 (Dart 3.10) |
| State Management | Riverpod 2 + riverpod_generator | 2.6.1 / 2.4.0 |
| Routing | go_router | 13.2.5 |
| Networking | Dio + Retrofit | 5.11.0 / 4.0.3 |
| Models | Freezed + json_serializable | 2.5.2 / 6.8.0 |
| Secure Storage | flutter_secure_storage | 9.2.4 |
| UI | Material 3 + google_fonts (Inter) | 6.3.3 |
| Charts | fl_chart | 0.66.2 |
| Animations | flutter_animate | 4.5.2 |

#### 4. Prerequisites
- Flutter SDK 3.44.9 (stable channel)
- Dart SDK >=3.0.0 <4.0.0
- Android SDK with compileSdk/targetSdk 35, minSdk 21
- Java 17 (JVM target)
- Kotlin 2.3.20
- Gradle 9.1.0
- For web/desktop: respective platform SDKs

#### 5. Project Setup
```bash
# Clone repository
git clone <repo-url>
cd All_in_one_business_app

# Install Flutter dependencies
flutter pub get

# Run code generation (REQUIRED before first run)
flutter pub run build_runner build --delete-conflicting-outputs

# Verify
flutter analyze
```

#### 6. Running the App
```bash
# Run with mock data (default)
flutter run

# Run on specific platform
flutter run -d chrome
flutter run -d windows
flutter run -d macos
flutter run -d android

# Run against real backend
flutter run \
  --dart-define=USE_MOCKS=false \
  --dart-define=API_BASE_URL=https://your-api.example.com/v1
```

#### 7. Building for Release
```bash
# Android APK
flutter build apk --release

# Android App Bundle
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

**Note:** Release builds currently use debug signing config on Android. Replace with production signing config before publishing.

#### 8. Project Structure
```
lib/
  main.dart                    # Entry point — ProviderScope wrapper
  app/
    app.dart                   # MaterialApp.router
    router.dart                # go_router + RBAC redirects + Dashboard
    theme.dart                 # AppTheme (light/dark), AppSpacing, AppShapes
    env.dart                   # Env.baseUrl, Env.isMock
  core/
    network/                   # Dio, interceptors, API envelope, Result, AppException
    auth/                      # AuthState, AuthController, TokenStorage
    rbac/                      # Permission constants, RbacService, PermissionGuard
    generic_crud/              # CrudListVM/Screen, CrudFormVM/Screen, ColumnSpec
    widgets/                   # Shared UI components
  features/
    auth/                      # Login screen
    seed_crm/                  # Seed CRM module
    manufacturing_hrm/         # Manufacturing HRM module
    dental_inventory/          # Dental Inventory module
    hospital_billing/          # Hospital Billing module
    industrial_accounting/     # Industrial Accounting module
    diagnostic_admin/          # Diagnostic Admin module
    garment_pos/               # Garment POS module
  shared/
    domain/                    # Money, Address, CustomerRef
```

#### 9. Architecture
- Pattern: **MVVM** (View → ViewModel → Repository → ApiService → Dio)
- State: **Riverpod 2** exclusively
- Models: **Freezed** + **json_serializable**
- Networking: **Dio** + **Retrofit** with typed interfaces
- Routing: **go_router** with central redirect callback for auth + RBAC
- Error handling: **Result<T, AppException>** sealed type across all repository boundaries

#### 10. Modules & Routes
| Module | Routes | Permissions |
|---|---|---|
| Seed CRM | `/seed-crm/distributors[/new/:id]` | `seed_crm.distributor.view/create/edit` |
| Manufacturing HRM | `/manufacturing/workers[/new/:id]` | `manufacturing_hrm.worker.view/create/edit` |
| Dental Inventory | `/dental/supplies[/new/:id]` | `dental_inventory.supply.view/create/edit` |
| Hospital Billing | `/hospital/patient-bills[/new/:id]` | `hospital_billing.patient_bill.view/create/edit` |
| Industrial Accounting | `/industrial/expenses[/new/:id]` | `industrial_accounting.expense.view/create/edit` |
| Diagnostic Admin | `/diagnostic/lab-centers[/new/:id]` | `diagnostic_admin.lab_center.view/create/edit` |
| Garment POS | `/garment-pos`, `/garment-pos/history` | `garment_pos.terminal.view/sale.create/sale.view/sale.refund` |

#### 11. State Management
- `@Riverpod(keepAlive: true)` for AuthController and module repositories
- `AsyncNotifierProvider.autoDispose` for list/form ViewModels
- `NotifierProvider` for synchronous state (cart)
- `FutureProvider` for one-off async loads

#### 12. Networking & Interceptors
Interceptor chain order:
1. LogInterceptor (debug only)
2. AuthInterceptor — adds Bearer token
3. RefreshInterceptor — handles 401 with refresh token flow (uses Completer to prevent storms)
4. TenantInterceptor — adds X-Business-Id, X-Branch-Id, Accept-Language, X-Time-Zone
5. IdempotencyInterceptor — adds Idempotency-Key for POS/billing/accounting POST/PUT/PATCH
6. ErrorInterceptor — maps errors to typed `AppException`

API envelope contract:
- Success: `{success: true, data: T, meta: PagedMeta}`
- Error: `{success: false, error: {code, message, fieldErrors, traceId}}`

#### 13. Authentication & RBAC
- Tokens stored in `flutter_secure_storage` (access_token, refresh_token)
- Auth state: `AuthInitial` → `Authenticated` → `Unauthenticated`
- Session restore on cold start: **NOT IMPLEMENTED** — known limitation
- Permissions follow `module.resource.action` format (e.g., `seed_crm.distributor.view`)
- Route-level enforcement via redirect callback
- UI-level enforcement via `PermissionGuard` widget and `rbac.can()` checks

#### 14. Mock vs Real Backend
- Default: runs entirely against mock repositories (no network needed)
- Toggle via `--dart-define=USE_MOCKS=false`
- Each module has `Real*Repository` and `Mock*Repository`
- Base URL configured via `--dart-define=API_BASE_URL=...`

#### 15. Code Generation
```bash
# Full rebuild
flutter pub run build_runner build --delete-conflicting-outputs

# Watch mode (auto-regenerate on changes)
flutter pub run build_runner watch --delete-conflicting-outputs
```

Generated files: `*.freezed.dart`, `*.g.dart` (for Freezed, json_serializable, Retrofit, Riverpod)

#### 16. Testing
- `test/widget_test.dart` is the **default Flutter template** and references `MyApp()` which does not exist — **this test will fail to compile**
- **No unit tests or widget tests have been written yet**
- To fix existing test: update it to use `EnterpriseApp()` wrapped in `ProviderScope`
- Testing dependencies are present but unused

#### 17. Known Issues & Limitations
1. **Session restore**: App does not restore auth session on cold start; user must log in every time
2. **Stale test file**: `test/widget_test.dart` references non-existent `MyApp` class
3. **Orphaned MainActivity**: `android/app/src/main/kotlin/com/example/enterprise_app/MainActivity.kt` has wrong package name; actual manifest uses `com.example.all_in_one_business_app`
4. **Android signing**: Release builds use debug signing config — replace with production keystore before publishing
5. **Field-level validation**: Backend validation errors show as messages; individual form field mapping is future work
6. **No offline support**: No local database, caching, or sync workers
7. **No CI/CD**: No GitHub Actions, Fastlane, or automated pipelines configured
8. **SDK versions**: `minSdk`, `targetSdk`, `compileSdk` are delegated to Flutter defaults (typically 21/35/35 on Flutter 3.44.9) — not explicitly pinned in `build.gradle.kts`

#### 18. Common Commands Reference
| Task | Command |
|---|---|
| Install deps | `flutter pub get` |
| Run codegen | `flutter pub run build_runner build --delete-conflicting-outputs` |
| Run (mock) | `flutter run` |
| Run (real backend) | `flutter run --dart-define=USE_MOCKS=false --dart-define=API_BASE_URL=https://...` |
| Lint | `flutter analyze` |
| Build APK | `flutter build apk --release` |
| Build App Bundle | `flutter build appbundle --release` |
| Clean | `flutter clean` |

#### 19. Troubleshooting
- **Codegen errors**: Run `flutter clean && flutter pub get && flutter pub run build_runner build --delete-conflicting-outputs`
- **401 loop**: Check token refresh flow, `/auth/refresh` endpoint, and `TokenStorage`
- **403 forbidden**: Check `_requiredPermissionFor` mapping in `router.dart` and mock login permissions in `login_screen.dart`
- **List not loading**: Check repository provider, mock/real toggle, Retrofit endpoint, API envelope format
- **Form save fails**: Ensure `onSubmit` is awaited, repository returns `Result`, check backend validation

#### 20. Handover Checklist
Before handing over, verify:
- [ ] `flutter pub get` completes successfully
- [ ] `flutter pub run build_runner build --delete-conflicting-outputs` completes without errors
- [ ] `flutter analyze` shows no errors
- [ ] App launches and login screen appears
- [ ] Mock login works and dashboard shows 7 modules
- [ ] At least one module list screen loads with mock data
- [ ] Create form works for at least one module
- [ ] Edit form works for at least one module
- [ ] Navigation between list → create → edit → back works
- [ ] Permission-based hiding works (remove a permission from mock login and verify module disappears)
- [ ] POS terminal loads, cart add/increment/decrement works, checkout completes
- [ ] Real backend can be reached with `--dart-define=USE_MOCKS=false --dart-define=API_BASE_URL=...`
- [ ] Android release build completes
- [ ] Test file is fixed or removed (currently broken)

#### 21. Extension Points
- To add a new entity to existing module: add model → extend API → extend repository → add VMs → add routes → add permissions → add screens → update mock login → run codegen
- To add a new module: create `features/<module>/` folder following the pattern → add API → repository → VMs → screens → routes → permissions → dashboard tile → mock login → run codegen
- To add custom screen (non-CRUD like POS): reuse repository + Riverpod ViewModel + `AppAsyncView` + shared widgets + permission checks

## Implementation Notes
- The existing `README.md` is moved to `docs/ARCHITECTURE.md` to preserve it as a developer reference
- The new `README.md` should be concise but comprehensive (~200-300 lines) focusing on handover-relevant information
- All section content should be verified against actual code (router paths, permission strings, folder names)
- Do not include the generic/placeholder module names from the old README — use the actual industry-specific names from the code
