import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/rbac/permission.dart';
import '../../core/rbac/permission_guard.dart';

class AppShell extends ConsumerWidget {
  final Widget child;
  const AppShell({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rbac = ref.watch(rbacServiceProvider);
    final isMobile = MediaQuery.of(context).size.width < 600;
    final cs = Theme.of(context).colorScheme;

    final modules = <(String, String, IconData, String)>[
      ('Garment POS', '/garment-pos', Icons.shopping_bag, Permission.garmentPosTerminal),
      ('Seed CRM', '/seed-crm/distributors', Icons.agriculture, Permission.seedCrmView),
      ('Factory HRM', '/manufacturing/workers', Icons.precision_manufacturing, Permission.mfgHrmView),
      ('Dental Inventory', '/dental/supplies', Icons.healing, Permission.dentalInvView),
      ('Patient Billing', '/hospital/patient-bills', Icons.local_hospital, Permission.hospBillView),
      ('Industrial Accounting', '/industrial/expenses', Icons.account_balance, Permission.indAcctView),
      ('Lab Centers', '/diagnostic/lab-centers', Icons.science, Permission.diagAdminView),
    ];

    final allowedModules = modules.where((m) => rbac.can(m.$4)).toList();

    Widget navigationRail() {
      return NavigationRail(
        useIndicator: true,
        backgroundColor: cs.surfaceContainer,
        selectedIndex: _selectedIndex(context),
        onDestinationSelected: (index) {
          if (index == 0) {
            context.go('/');
          } else if (index - 1 < allowedModules.length) {
            context.go(allowedModules[index - 1].$2);
          }
        },
        destinations: [
          NavigationRailDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: Text('Home'),
          ),
          ...allowedModules.map((m) => NavigationRailDestination(
                icon: Icon(m.$3),
                selectedIcon: Icon(m.$3, color: cs.onPrimaryContainer),
                label: Text(m.$1),
              )),
        ],
      );
    }

    Widget mobileDrawer() {
      return NavigationDrawer(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.business, size: 32, color: cs.primary),
                const SizedBox(height: 12),
                Text(
                  'Enterprise App',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Business Suite',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: cs.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
          const Divider(),
          ...allowedModules.map((m) {
            return NavigationDrawerDestination(
              icon: Icon(m.$3),
              selectedIcon: Icon(m.$3, color: cs.primary),
              label: Text(m.$1),
            );
          }),
        ],
      );
    }

    return Scaffold(
      body: Row(
        children: [
          if (!isMobile) navigationRail(),
          Expanded(child: child),
        ],
      ),
      drawer: isMobile ? mobileDrawer() : null,
    );
  }

  int _selectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    if (location == '/') return 0;
    final modules = <String>[
      '/garment-pos', '/seed-crm/distributors', '/manufacturing/workers',
      '/dental/supplies', '/hospital/patient-bills', '/industrial/expenses', '/diagnostic/lab-centers',
    ];
    final index = modules.indexWhere((m) => location.startsWith(m));
    return index >= 0 ? index + 1 : 0;
  }
}
