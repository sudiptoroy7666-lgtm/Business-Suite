import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:fl_chart/fl_chart.dart';

import '../app/theme.dart';
import '../core/auth/auth_controller.dart';
import '../core/auth/auth_state.dart';
import '../core/rbac/permission.dart';
import '../core/rbac/permission_guard.dart';
import '../core/widgets/app_scaffold.dart';
import '../core/widgets/app_shell.dart';
import '../features/industrial_accounting/industrial_accounting_screens.dart';
import '../features/auth/login_screen.dart';
import '../features/hospital_billing/hospital_billing_screens.dart';
import '../features/diagnostic_admin/diagnostic_admin_screens.dart';
import '../features/seed_crm/seed_crm_screens.dart';
import '../features/manufacturing_hrm/manufacturing_hrm_screens.dart';
import '../features/dental_inventory/dental_inventory_screens.dart';
import '../features/garment_pos/garment_pos_screens.dart';

String? _requiredPermissionFor(String location) {
  if (location == '/seed-crm/distributors/new') return Permission.seedCrmCreate;
  if (location.startsWith('/seed-crm/distributors/') && location != '/seed-crm/distributors') {
    return Permission.seedCrmEdit;
  }
  if (location.startsWith('/seed-crm')) return Permission.seedCrmView;

  if (location == '/manufacturing/workers/new') return Permission.mfgHrmCreate;
  if (location.startsWith('/manufacturing/workers/') && location != '/manufacturing/workers') {
    return Permission.mfgHrmEdit;
  }
  if (location.startsWith('/manufacturing')) return Permission.mfgHrmView;

  if (location == '/dental/supplies/new') {
    return Permission.dentalInvCreate;
  }
  if (location.startsWith('/dental/supplies/') &&
      location != '/dental/supplies') {
    return Permission.dentalInvEdit;
  }
  if (location.startsWith('/dental')) return Permission.dentalInvView;

  if (location == '/hospital/patient-bills/new') {
    return Permission.hospBillCreate;
  }
  if (location.startsWith('/hospital/patient-bills/') &&
      location != '/hospital/patient-bills') {
    return Permission.hospBillEdit;
  }
  if (location.startsWith('/hospital')) return Permission.hospBillView;

  if (location == '/industrial/expenses/new') {
    return Permission.indAcctCreate;
  }
  if (location.startsWith('/industrial/expenses/') &&
      location != '/industrial/expenses') {
    return Permission.indAcctEdit;
  }
  if (location.startsWith('/industrial')) {
    return Permission.indAcctView;
  }

  if (location == '/diagnostic/lab-centers/new') {
    return Permission.diagAdminCreate;
  }
  if (location.startsWith('/diagnostic/lab-centers/') &&
      location != '/diagnostic/lab-centers') {
    return Permission.diagAdminEdit;
  }
  if (location.startsWith('/diagnostic')) return Permission.diagAdminView;

  if (location == '/garment-pos/history') return Permission.garmentPosHistory;
  if (location.startsWith('/garment-pos')) return Permission.garmentPosTerminal;

  return null;
}

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authControllerProvider);

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final isAuthenticated = authState is Authenticated;
      final location = state.uri.path;

      if (!isAuthenticated && location != '/login') {
        return '/login';
      }

      if (isAuthenticated && location == '/login') {
        return '/';
      }

      if (!isAuthenticated) {
        return null;
      }

      if (location == '/forbidden') {
        return null;
      }

      final requiredPermission = _requiredPermissionFor(location);
      if (requiredPermission == null) {
        return null;
      }

      final rbac = ref.read(rbacServiceProvider);
      if (!rbac.can(requiredPermission)) {
        return '/forbidden';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const ModuleDashboardScreen(),
      ),
      GoRoute(
        path: '/forbidden',
        builder: (context, state) => const Scaffold(
          body: Center(
            child: Text('You do not have permission to access this screen.'),
          ),
        ),
      ),

      ShellRoute(
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          // Seed CRM
          GoRoute(
            path: '/seed-crm/distributors',
            builder: (context, state) => const DistributorLeadsListScreen(),
            routes: [
              GoRoute(
                path: 'new',
                builder: (context, state) => const DistributorLeadFormScreen(id: ''),
              ),
              GoRoute(
                path: ':id',
                builder: (context, state) =>
                    DistributorLeadFormScreen(id: state.pathParameters['id']!),
              ),
            ],
          ),

          // Manufacturing HRM
          GoRoute(
            path: '/manufacturing/workers',
            builder: (context, state) => const FactoryWorkersListScreen(),
            routes: [
              GoRoute(
                path: 'new',
                builder: (context, state) => const FactoryWorkerFormScreen(id: ''),
              ),
              GoRoute(
                path: ':id',
                builder: (context, state) =>
                    FactoryWorkerFormScreen(id: state.pathParameters['id']!),
              ),
            ],
          ),

          // Dental Inventory
          GoRoute(
            path: '/dental/supplies',
            builder: (context, state) => const DentalSuppliesListScreen(),
            routes: [
              GoRoute(
                path: 'new',
                builder: (context, state) => const DentalSupplyFormScreen(id: ''),
              ),
              GoRoute(
                path: ':id',
                builder: (context, state) =>
                    DentalSupplyFormScreen(id: state.pathParameters['id']!),
              ),
            ],
          ),

          // Hospital Billing
          GoRoute(
            path: '/hospital/patient-bills',
            builder: (context, state) => const PatientBillsListScreen(),
            routes: [
              GoRoute(
                path: 'new',
                builder: (context, state) => const PatientBillFormScreen(id: ''),
              ),
              GoRoute(
                path: ':id',
                builder: (context, state) =>
                    PatientBillFormScreen(id: state.pathParameters['id']!),
              ),
            ],
          ),

          // Industrial Accounting
          GoRoute(
            path: '/industrial/expenses',
            builder: (context, state) => const IndustrialExpensesListScreen(),
            routes: [
              GoRoute(
                path: 'new',
                builder: (context, state) => const IndustrialExpenseFormScreen(id: ''),
              ),
              GoRoute(
                path: ':id',
                builder: (context, state) =>
                    IndustrialExpenseFormScreen(id: state.pathParameters['id']!),
              ),
            ],
          ),

          // Diagnostic Admin
          GoRoute(
            path: '/diagnostic/lab-centers',
            builder: (context, state) => const LabCentersListScreen(),
            routes: [
              GoRoute(
                path: 'new',
                builder: (context, state) => const LabCenterFormScreen(id: ''),
              ),
              GoRoute(
                path: ':id',
                builder: (context, state) =>
                    LabCenterFormScreen(id: state.pathParameters['id']!),
              ),
            ],
          ),

          // Garment POS
          GoRoute(
            path: '/garment-pos',
            builder: (context, state) => const PosTerminalScreen(),
          ),
          GoRoute(
            path: '/garment-pos/history',
            builder: (context, state) => const PosSalesHistoryScreen(),
          ),
        ],
      ),
    ],
  );
});

// lib/app/router.dart (ModuleDashboardScreen replacement)
// Add this class to your existing router.dart file

class ModuleDashboardScreen extends ConsumerWidget {
  const ModuleDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rbac = ref.watch(rbacServiceProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = MediaQuery.of(context).size.width < 768;

    final modules = <_DashboardModule>[
      _DashboardModule('Garment POS', '/garment-pos', Icons.point_of_sale_rounded, Permission.garmentPosTerminal, AppTheme.primaryGradient, 'Sales & Checkout'),
      _DashboardModule('Seed CRM', '/seed-crm/distributors', Icons.groups_rounded, Permission.seedCrmView, AppTheme.successGradient, 'Distributor Leads'),
      _DashboardModule('Factory HRM', '/manufacturing/workers', Icons.precision_manufacturing_rounded, Permission.mfgHrmView, AppTheme.warningGradient, 'Worker Management'),
      _DashboardModule('Dental Inventory', '/dental/supplies', Icons.inventory_2_rounded, Permission.dentalInvView, const LinearGradient(colors: [Color(0xFF06B6D4), Color(0xFF3B82F6)]), 'Supply Tracking'),
      _DashboardModule('Patient Billing', '/hospital/patient-bills', Icons.receipt_long_rounded, Permission.hospBillView, AppTheme.errorGradient, 'Invoice Management'),
      _DashboardModule('Industrial Accounting', '/industrial/expenses', Icons.account_balance_rounded, Permission.indAcctView, const LinearGradient(colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)]), 'Expense Tracking'),
      _DashboardModule('Lab Centers', '/diagnostic/lab-centers', Icons.science_rounded, Permission.diagAdminView, const LinearGradient(colors: [Color(0xFF14B8A6), Color(0xFF10B981)]), 'Center Management'),
    ];

    final allowedModules = modules.where((m) => rbac.can(m.permission)).toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ─── Premium Header ───
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.fromLTRB(24, MediaQuery.of(context).padding.top + 24, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          gradient: AppTheme.primaryGradient,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: AppShadows.glow(AppTheme.primary),
                        ),
                        child: const Icon(Icons.business_rounded, color: Colors.white, size: 24),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Enterprise Suite',
                              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.5,
                              ),
                            ),
                            Text(
                              'Welcome back! Here\'s your business overview.',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppTheme.slate400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.1),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),

          // ─── KPI Cards ───
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                height: 170,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _KpiCard(
                      title: 'Total Revenue',
                      value: '\$124,500',
                      change: '+12.5%',
                      isPositive: true,
                      icon: Icons.trending_up_rounded,
                      gradient: AppTheme.primaryGradient,
                      sparkData: [10, 15, 12, 18, 22, 20, 25],
                    ),
                    const SizedBox(width: 16),
                    _KpiCard(
                      title: 'Active Leads',
                      value: '142',
                      change: '+8.2%',
                      isPositive: true,
                      icon: Icons.people_alt_rounded,
                      gradient: AppTheme.successGradient,
                      sparkData: [5, 8, 6, 12, 10, 14, 16],
                    ),
                    const SizedBox(width: 16),
                    _KpiCard(
                      title: 'Low Stock',
                      value: '8',
                      change: '-2.1%',
                      isPositive: false,
                      icon: Icons.warning_amber_rounded,
                      gradient: AppTheme.warningGradient,
                      sparkData: [2, 4, 3, 5, 7, 6, 8],
                    ),
                    const SizedBox(width: 16),
                    _KpiCard(
                      title: 'Pending Bills',
                      value: '23',
                      change: '+5.4%',
                      isPositive: true,
                      icon: Icons.receipt_rounded,
                      gradient: AppTheme.errorGradient,
                      sparkData: [10, 8, 12, 9, 15, 11, 14],
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 500.ms, delay: 100.ms).slideY(begin: 0.1),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 32)),

          // ─── Section Header ───
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Text(
                    'Modules',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'View All',
                      style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          // ─── Module Grid ───
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            sliver: SliverGrid.builder(
              itemCount: allowedModules.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isMobile ? 2 : 3,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                mainAxisExtent: isMobile ? 190 : 150, // ← REPLACES childAspectRatio
              ),
              itemBuilder: (context, index) {
                final module = allowedModules[index];
                return _ModuleCard(module: module)
                    .animate(delay: (index * 80).ms)
                    .fadeIn(duration: 400.ms)
                    .slideY(begin: 0.2, duration: 400.ms, curve: Curves.easeOutCubic);
              },
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 40)),
        ],
      ),
    );
  }
}

class _DashboardModule {
  final String name;
  final String path;
  final IconData icon;
  final String permission;
  final Gradient gradient;
  final String subtitle;

  _DashboardModule(this.name, this.path, this.icon, this.permission, this.gradient, this.subtitle);
}

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final String change;
  final bool isPositive;
  final IconData icon;
  final Gradient gradient;
  final List<double> sparkData;

  const _KpiCard({
    required this.title,
    required this.value,
    required this.change,
    required this.isPositive,
    required this.icon,
    required this.gradient,
    required this.sparkData,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: 200,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.slate900 : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? AppTheme.slate800 : AppTheme.slate200),
        boxShadow: AppShadows.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  gradient: gradient,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: Colors.white),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: (isPositive ? AppTheme.success : AppTheme.error).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  change,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: isPositive ? AppTheme.success : AppTheme.error,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppTheme.slate400,
            ),
          ),
        ],
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  final _DashboardModule module;
  const _ModuleCard({required this.module});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppTheme.slate900 : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? AppTheme.slate800 : AppTheme.slate200),
        boxShadow: AppShadows.sm,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.push(module.path),
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16), // ← was 20
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48, // ← was 52
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: module.gradient,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: AppShadows.glow(module.gradient.colors.first),
                  ),
                  child: Icon(module.icon, size: 24, color: Colors.white),
                ),
                const Spacer(),
                Text(
                  module.name,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  module.subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.slate400,
                    fontSize: 11,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class _SparkLine extends StatelessWidget {
  final List<double> data;
  final Color color;
  final double strokeWidth;

  const _SparkLine({
    required this.data,
    required this.color,
    required this.strokeWidth,
  });

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return const SizedBox.shrink();
    final min = data.reduce((a, b) => a < b ? a : b);
    final max = data.reduce((a, b) => a > b ? a : b);
    final range = max - min;
    final safeRange = range == 0 ? 1 : range;

    final points = data.asMap().entries.map((entry) {
      final x = entry.key / (data.length - 1);
      final y = 1 - (entry.value - min) / safeRange;
      return FlSpot(x, y);
    }).toList();

    return LineChart(
      LineChartData(
        lineBarsData: [
          LineChartBarData(
            spots: points,
            isCurved: false,
            color: color,
            barWidth: strokeWidth,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(show: false),
          ),
        ],
        minX: 0,
        maxX: 1,
        minY: 0,
        maxY: 1,
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: const FlTitlesData(show: false),
      ),
      duration: Duration.zero,
    );
  }
}
