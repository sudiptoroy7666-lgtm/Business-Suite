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

class ModuleDashboardScreen extends ConsumerWidget {
  const ModuleDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rbac = ref.watch(rbacServiceProvider);
    final authState = ref.watch(authControllerProvider);
    final greeting = authState is Authenticated ? 'Welcome back' : 'Welcome back';

    final modules = <(String, String, String, IconData)>[
      ('Garment POS', '/garment-pos', Permission.garmentPosTerminal, Icons.shopping_bag),
      ('Seed CRM', '/seed-crm/distributors', Permission.seedCrmView, Icons.agriculture),
      ('Factory HRM', '/manufacturing/workers', Permission.mfgHrmView, Icons.precision_manufacturing),
      ('Dental Inventory', '/dental/supplies', Permission.dentalInvView, Icons.healing),
      ('Patient Billing', '/hospital/patient-bills', Permission.hospBillView, Icons.local_hospital),
      ('Industrial Accounting', '/industrial/expenses', Permission.indAcctView, Icons.account_balance),
      ('Lab Centers', '/diagnostic/lab-centers', Permission.diagAdminView, Icons.science),
    ];

    final allowedModules =
        modules.where((module) => rbac.can(module.$3)).toList();

    return PopScope(
      canPop: false,
      child: AppScaffold(
        title: 'Enterprise Modules',
        child: RefreshIndicator(
          onRefresh: () async {},
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                greeting,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                'Select a module to get started',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
              const SizedBox(height: 24),
              Text('Overview', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  _buildKpiCard(context, 'Total Revenue', '\$124,500', Icons.attach_money, [10, 15, 12, 18, 22, 20, 25]),
                  _buildKpiCard(context, 'Active Leads', '142', Icons.people_outline, [5, 8, 6, 12, 10, 14, 16]),
                  _buildKpiCard(context, 'Low Stock Items', '8', Icons.warning_amber_rounded, [2, 4, 3, 5, 7, 6, 8], isAlert: true),
                  _buildKpiCard(context, 'Pending Bills', '23', Icons.receipt_long, [10, 8, 12, 9, 15, 11, 14]),
                ],
              ),
              const SizedBox(height: 24),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.4,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: allowedModules.length,
                itemBuilder: (context, index) {
                  final module = allowedModules[index];
                  return Card(
                    child: InkWell(
                      onTap: () => context.push(module.$2),
                      borderRadius: AppShapes.md,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Theme.of(context).colorScheme.primaryContainer,
                                    Theme.of(context).colorScheme.primary,
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: AppShapes.sm,
                              ),
                              child: Icon(
                                module.$4,
                                size: 24,
                                color: Theme.of(context).colorScheme.onPrimaryContainer,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              module.$1,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Tap to open',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ).animate().fadeIn(duration: 400.ms, delay: (index * 80).ms).slideY(begin: 0.2, duration: 400.ms, delay: (index * 80).ms);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildKpiCard(BuildContext context, String title, String value, IconData icon, List<double> sparkData, {bool isAlert = false}) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          width: 200,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Icon(icon, color: isAlert ? cs.error : cs.primary, size: 20),
                const SizedBox(width: 8),
                Text(title, style: Theme.of(context).textTheme.bodyMedium),
              ]),
              const SizedBox(height: 8),
              Text(value, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              SizedBox(
                height: 40,
                child: _SparkLine(
                  data: sparkData,
                  color: isAlert ? cs.error : cs.primary,
                  strokeWidth: 2,
                ),
              ),
            ],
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
