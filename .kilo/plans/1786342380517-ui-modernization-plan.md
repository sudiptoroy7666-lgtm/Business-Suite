# UI Modernization Plan

## Goal
Remake the entire app UI to look modern, professional, and enterprise-grade without breaking any existing features, routing, state management, business logic, or data models.

## Constraints
- **No new dependencies**. Use only existing libs: `flutter/material`, `google_fonts`, `flutter_animate`, `shimmer`, `fl_chart`.
- **No breaking changes** to any public widget constructor signature used by feature screens.
- **No changes** to routing, providers, VMs, models, or business logic.
- **No new tests required** beyond `flutter analyze` and manual verification; existing `widget_test.dart` is default Flutter template smoke test.

## Key Design Decisions

### Theme Strategy
- Use `ColorScheme.fromSeed(seedColor: AppTheme.primary)` for light/dark instead of hardcoded per-color `ColorScheme`.
- Add semantic colors (`success`, `warning`, `info`) as custom `Color` constants, not in `ColorScheme`.
- Typography: `GoogleFonts.inter()` with explicit textTheme; define `AppTextStyles` extension for convenience but do NOT create a custom font family.
- Spacing/shape: simple `const` classes `AppSpacing`, `AppShapes` with `EdgeInsets` and `BorderRadius` values.

### Responsive Breakpoints
- Compact: < 600 (mobile)
- Medium: 600 - 840 (tablet)  
- Expanded: 840 - 1200 (small desktop)
- Large: > 1200 (desktop)

### Navigation (AppShell)
- Keep `AppShell({required Widget child})` signature.
- Desktop/tablet: upgrade `NavigationRail` to `NavigationRail.useIndicator`, add `NavigationRailDestination` with `icon`/`selectedIcon`, active indicator color = `colorScheme.primary`.
- Mobile: upgrade `Drawer` to `NavigationDrawer` (Material3) with `NavigationDrawerDestination` instead of basic `ListView`. Add user profile header.
- Remove bottom nav reference; drawer is correct for module switching.

### Forms
- Mobile: keep single-column `ListView`.
- Tablet+: use `GridView` with 2 columns (desktop: 3 columns).
- Section headers: simple `Card` with `ListTile` title or `Text` with divider.
- Sticky save bar: only on mobile, via `Scaffold.bottomNavigationBar`.

### Tables
- Mobile: enhanced card list with action buttons inline.
- Desktop: enhanced `DataTable` with `DataRow` hover color, `DataCell` alignment (numeric right-aligned). No sorting (would require VM changes). No sticky header (requires `SingleChildScrollView` anyway).
- `ColumnSpec` gets optional `numeric` bool (already exists) and optional `actions` widget builder (new, nullable). `AppResponsiveDataView` gets optional `actions` slot.

### Dashboard
- No charts. Keep as module launcher.
- Modernize: header with greeting, search bar, module cards with gradient icon backgrounds and `flutter_animate` entrance stagger.

### Login
- Keep mock behavior.
- UI: email + password fields (collected but ignored), sign-in button with loading state. Mobile: single column. Desktop: split layout with left branding panel.

### Animations
- Use `flutter_animate` only for: page entrance (`FadeTransition` + `SlideTransition`), list stagger, card tap feedback. No spring/bounce animations.

## Task List

### Phase 1: Theme & Core Widgets
1. **theme.dart**: Replace hardcoded `ColorScheme` with `ColorScheme.fromSeed`. Add `AppSpacing` (4,8,12,16,20,24,32,40), `AppShapes` (sm:8, md:12, lg:16), `AppColors` (success/warning/info). Upgrade `cardTheme` to `CardTheme(elevation: 1, shape: ...)`. Upgrade `inputDecorationTheme` to filled. Upgrade `appBarTheme`.
2. **app_button.dart**: Add `AppButtonVariant` enum (filled, tonal, outlined, text). Add `size` enum (sm, md, lg). Add `icon` param. Keep `AppButton(text, onPressed, isLoading)` backward-compatible.
3. **app_text_field.dart**: Switch to `filled: true`, proper borders with radius from `AppShapes.md`. Add `prefixIcon`, `suffixIcon`, `helperText` support. Keep existing params required.
4. **app_dropdown.dart**: Upgrade to `DropdownMenu` (Flutter 3.16+) OR keep `DropdownButtonFormField` with filled styling. `DropdownMenu` is preferred if SDK >= 3.16; otherwise keep old widget with new decoration.

### Phase 2: Shell & Scaffold
5. **app_scaffold.dart**: Upgrade AppBar: `centerTitle: false` (enterprise left-aligned), `scrolledUnderElevation: 1`, proper `backgroundColor` and `foregroundColor`. Add optional `bottomNavigationBar`.
6. **app_shell.dart**: Desktop rail → `NavigationRail.useIndicator(backgroundColor: ...)`. Mobile drawer → `NavigationDrawer` with `NavigationDrawerDestination`. Add user header in drawer. Keep active-index logic.
7. **login_screen.dart**: Replace mock button with email/password form. Mock login still uses `ref.read(authControllerProvider.notifier).login(...)` after button press. Add `AutofillGroup`, `TextInputAction.next`, obscure password.

### Phase 3: Dashboard & Lists
8. **ModuleDashboardScreen** (in `router.dart`): Add greeting header, search/filter modules. Redesign cards: `Card` with `Container` decoration (gradient icon bg), `flutter_animate` stagger. Keep grid 2-column.
9. **app_data_table.dart**: Desktop: add `hoverColor` via `DataRow.byIndex` or theme. Mobile cards: add action `IconButton`s in trailing. Add nullable `actions` column.
10. **crud_list_screen.dart**: Wrap in `RefreshIndicator`. Replace empty text with `IllustratedEmptyState`. Replace error text with `ErrorState` widget (icon + message + retry).

### Phase 4: Forms
11. **crud_form_screen.dart**: Add `SliverAppBar` for title. Wrap `builder` output in `LayoutBuilder` to switch between single column and responsive grid. Add bottom sticky save bar on compact.
12. **All 7 feature form screens**: Keep all existing field logic. Wrap section content in `Card` with section header. No new fields. No changes to save logic.

### Phase 5: Polish
13. **status_chip.dart**: Switch from custom `Container` to `Chip` (Material3) or `FilterChip`. Keep `StatusChip(status, color)` signature.
14. **confirm_dialog.dart**: Upgrade `AlertDialog` with icon slot, `actionsAlignment`, styled buttons. Keep `showConfirmDialog` signature.
15. **app_async_view.dart**: Add `EmptyState` and `ErrorState` widgets. Improve `ShimmerLoader` padding and border radius.
16. **money_text.dart**: Add `NumberFormat.currency` with `locale: 'en_US'`. Negative color = `theme.colorScheme.error`.

## Validation
- `flutter analyze` passes after each file change.
- `flutter run` on mobile (iPhone/Android size), tablet (iPad size), desktop (Mac/Windows 1280px+).
- Verify: login mock works, all 7 modules open, CRUD list/form/save works, RBAC hides modules when permission removed, drawer/rail navigation works.
