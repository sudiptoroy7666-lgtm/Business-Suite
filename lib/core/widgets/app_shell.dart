// lib/core/widgets/app_shell.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../app/theme.dart';
import '../../core/rbac/permission.dart';
import '../../core/rbac/permission_guard.dart';

class AppShell extends ConsumerWidget {
  final Widget child;
  const AppShell({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rbac = ref.watch(rbacServiceProvider);
    final isMobile = MediaQuery.of(context).size.width < 768;
    final isTablet = MediaQuery.of(context).size.width >= 768 && MediaQuery.of(context).size.width < 1024;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final modules = <_ModuleConfig>[
      _ModuleConfig('POS', '/garment-pos', Icons.point_of_sale_rounded, Permission.garmentPosTerminal, AppTheme.primaryGradient),
      _ModuleConfig('CRM', '/seed-crm/distributors', Icons.groups_rounded, Permission.seedCrmView, AppTheme.successGradient),
      _ModuleConfig('HRM', '/manufacturing/workers', Icons.precision_manufacturing_rounded, Permission.mfgHrmView, AppTheme.warningGradient),
      _ModuleConfig('Inventory', '/dental/supplies', Icons.inventory_2_rounded, Permission.dentalInvView, const LinearGradient(colors: [Color(0xFF06B6D4), Color(0xFF3B82F6)])),
      _ModuleConfig('Billing', '/hospital/patient-bills', Icons.receipt_long_rounded, Permission.hospBillView, AppTheme.errorGradient),
      _ModuleConfig('Finance', '/industrial/expenses', Icons.account_balance_rounded, Permission.indAcctView, const LinearGradient(colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)])),
      _ModuleConfig('Labs', '/diagnostic/lab-centers', Icons.science_rounded, Permission.diagAdminView, const LinearGradient(colors: [Color(0xFF14B8A6), Color(0xFF10B981)])),
    ];

    final allowedModules = modules.where((m) => rbac.can(m.permission)).toList();

    if (isMobile) {
      return Scaffold(
        body: child,
        bottomNavigationBar: _MobileNavBar(allowedModules: allowedModules),
      );
    }

    return Scaffold(
      body: Row(
        children: [
          _DesktopSidebar(allowedModules: allowedModules, expanded: !isTablet),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class _ModuleConfig {
  final String label;
  final String path;
  final IconData icon;
  final String permission;
  final Gradient gradient;

  _ModuleConfig(this.label, this.path, this.icon, this.permission, this.gradient);
}

// ─── Mobile Bottom Navigation ───
class _MobileNavBar extends StatelessWidget {
  final List<_ModuleConfig> allowedModules;

  const _MobileNavBar({required this.allowedModules});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Home + max 4 modules + More
    final visibleModules = allowedModules.take(4).toList();

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppTheme.slate900 : Colors.white,
        border: Border(top: BorderSide(color: isDark ? AppTheme.slate800 : AppTheme.slate200)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.home_rounded,
                label: 'Home',
                isSelected: location == '/',
                onTap: () => context.go('/'),
              ),
              ...visibleModules.map((m) => _NavItem(
                icon: m.icon,
                label: m.label,
                isSelected: location.startsWith(m.path),
                gradient: m.gradient,
                onTap: () => context.go(m.path),
              )),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final Gradient? gradient;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: 200.ms,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: isSelected
              ? (gradient?.colors.first ?? AppTheme.primary).withOpacity(0.1)
              : Colors.transparent,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 22,
              color: isSelected
                  ? (gradient?.colors.first ?? AppTheme.primary)
                  : AppTheme.slate400,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected
                    ? (gradient?.colors.first ?? AppTheme.primary)
                    : AppTheme.slate400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Desktop Sidebar ───
class _DesktopSidebar extends StatelessWidget {
  final List<_ModuleConfig> allowedModules;
  final bool expanded;

  const _DesktopSidebar({
    required this.allowedModules,
    required this.expanded,
  });

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedContainer(
      duration: 300.ms,
      width: expanded ? 260 : 72,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.slate900 : Colors.white,
        border: Border(
          right: BorderSide(color: isDark ? AppTheme.slate800 : AppTheme.slate200),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo / Brand
          Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    gradient: AppTheme.primaryGradient,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: AppShadows.glow(AppTheme.primary),
                  ),
                  child: const Icon(Icons.business_rounded, color: Colors.white, size: 20),
                ),
                if (expanded) ...[
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Enterprise',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'Business Suite',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.slate400,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          // Home
          _SidebarItem(
            icon: Icons.home_rounded,
            label: 'Dashboard',
            isSelected: location == '/',
            expanded: expanded,
            onTap: () => context.go('/'),
          ),

          const SizedBox(height: 16),

          if (expanded)
            Padding(
              padding: const EdgeInsets.only(bottom: 8, left: 12),
              child: Text(
                'MODULES',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppTheme.slate400,
                  letterSpacing: 1.2,
                ),
              ),
            ),

          // Module Items
          Expanded(
            child: ListView.builder(
              itemCount: allowedModules.length,
              itemBuilder: (context, index) {
                final module = allowedModules[index];
                return _SidebarItem(
                  icon: module.icon,
                  label: module.label,
                  isSelected: location.startsWith(module.path),
                  expanded: expanded,
                  gradient: module.gradient,
                  onTap: () => context.go(module.path),
                ).animate(delay: (index * 50).ms).fadeIn(duration: 300.ms).slideX(begin: -0.1);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final bool expanded;
  final Gradient? gradient;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.expanded,
    required this.onTap,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = gradient?.colors.first ?? AppTheme.primary;

    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: AnimatedContainer(
            duration: 200.ms,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: isSelected ? activeColor.withOpacity(0.1) : Colors.transparent,
            ),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    gradient: isSelected ? gradient : null,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    icon,
                    size: 18,
                    color: isSelected ? Colors.white : AppTheme.slate400,
                  ),
                ),
                if (expanded) ...[
                  const SizedBox(width: 12),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                      color: isSelected ? activeColor : AppTheme.slate500,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}