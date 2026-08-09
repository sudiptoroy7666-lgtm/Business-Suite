import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/auth/auth_controller.dart';
import '../core/auth/auth_state.dart';
import '../core/rbac/permission.dart';
import '../core/rbac/permission_guard.dart';
import '../core/widgets/app_scaffold.dart';
import '../features/accounting/accounting_screens.dart';
import '../features/auth/login_screen.dart';
import '../features/billing/billing_screens.dart';
import '../features/business/business_screens.dart';
import '../features/crm/crm_screens.dart';
import '../features/hrm/hrm_screens.dart';
import '../features/inventory/inventory_screens.dart';
import '../features/pos/pos_screens.dart';

String? _requiredPermissionFor(String location) {
  if (location == '/crm/leads/new') return Permission.crmLeadCreate;
  if (location.startsWith('/crm/leads/') && location != '/crm/leads') {
    return Permission.crmLeadEdit;
  }
  if (location.startsWith('/crm')) return Permission.crmLeadView;

  if (location == '/hrm/employees/new') return Permission.hrmEmployeeCreate;
  if (location.startsWith('/hrm/employees/') && location != '/hrm/employees') {
    return Permission.hrmEmployeeEdit;
  }
  if (location.startsWith('/hrm')) return Permission.hrmEmployeeView;

  if (location == '/inventory/products/new') {
    return Permission.inventoryProductCreate;
  }
  if (location.startsWith('/inventory/products/') &&
      location != '/inventory/products') {
    return Permission.inventoryProductEdit;
  }
  if (location.startsWith('/inventory')) return Permission.inventoryProductView;

  if (location == '/billing/invoices/new') {
    return Permission.billingInvoiceCreate;
  }
  if (location.startsWith('/billing/invoices/') &&
      location != '/billing/invoices') {
    return Permission.billingInvoiceEdit;
  }
  if (location.startsWith('/billing')) return Permission.billingInvoiceView;

  if (location == '/accounting/expenses/new') {
    return Permission.accountingExpenseCreate;
  }
  if (location.startsWith('/accounting/expenses/') &&
      location != '/accounting/expenses') {
    return Permission.accountingExpenseEdit;
  }
  if (location.startsWith('/accounting')) {
    return Permission.accountingExpenseView;
  }

  if (location == '/business/branches/new') {
    return Permission.businessBranchCreate;
  }
  if (location.startsWith('/business/branches/') &&
      location != '/business/branches') {
    return Permission.businessBranchEdit;
  }
  if (location.startsWith('/business')) return Permission.businessBranchView;

  if (location == '/pos/history') return Permission.posSalesView;
  if (location.startsWith('/pos')) return Permission.posTerminalView;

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

      // CRM
      GoRoute(
        path: '/crm/leads',
        builder: (context, state) => const LeadsListScreen(),
        routes: [
          GoRoute(
            path: 'new',
            builder: (context, state) => const LeadFormScreen(id: ''),
          ),
          GoRoute(
            path: ':id',
            builder: (context, state) =>
                LeadFormScreen(id: state.pathParameters['id']!),
          ),
        ],
      ),

      // HRM
      GoRoute(
        path: '/hrm/employees',
        builder: (context, state) => const EmployeesListScreen(),
        routes: [
          GoRoute(
            path: 'new',
            builder: (context, state) => const EmployeeFormScreen(id: ''),
          ),
          GoRoute(
            path: ':id',
            builder: (context, state) =>
                EmployeeFormScreen(id: state.pathParameters['id']!),
          ),
        ],
      ),

      // Inventory
      GoRoute(
        path: '/inventory/products',
        builder: (context, state) => const ProductsListScreen(),
        routes: [
          GoRoute(
            path: 'new',
            builder: (context, state) => const ProductFormScreen(id: ''),
          ),
          GoRoute(
            path: ':id',
            builder: (context, state) =>
                ProductFormScreen(id: state.pathParameters['id']!),
          ),
        ],
      ),

      // Billing
      GoRoute(
        path: '/billing/invoices',
        builder: (context, state) => const InvoicesListScreen(),
        routes: [
          GoRoute(
            path: 'new',
            builder: (context, state) => const InvoiceFormScreen(id: ''),
          ),
          GoRoute(
            path: ':id',
            builder: (context, state) =>
                InvoiceFormScreen(id: state.pathParameters['id']!),
          ),
        ],
      ),

      // Accounting
      GoRoute(
        path: '/accounting/expenses',
        builder: (context, state) => const ExpensesListScreen(),
        routes: [
          GoRoute(
            path: 'new',
            builder: (context, state) => const ExpenseFormScreen(id: ''),
          ),
          GoRoute(
            path: ':id',
            builder: (context, state) =>
                ExpenseFormScreen(id: state.pathParameters['id']!),
          ),
        ],
      ),

      // Business
      GoRoute(
        path: '/business/branches',
        builder: (context, state) => const BranchesListScreen(),
        routes: [
          GoRoute(
            path: 'new',
            builder: (context, state) => const BranchFormScreen(id: ''),
          ),
          GoRoute(
            path: ':id',
            builder: (context, state) =>
                BranchFormScreen(id: state.pathParameters['id']!),
          ),
        ],
      ),

      // POS
      GoRoute(
        path: '/pos',
        builder: (context, state) => const PosTerminalScreen(),
      ),
      GoRoute(
        path: '/pos/history',
        builder: (context, state) => const PosSalesHistoryScreen(),
      ),
    ],
  );
});

class ModuleDashboardScreen extends ConsumerWidget {
  const ModuleDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rbac = ref.watch(rbacServiceProvider);

    final modules = <(String, String, String)>[
      ('POS Terminal', '/pos', Permission.posTerminalView),
      ('POS Sales History', '/pos/history', Permission.posSalesView),
      ('CRM Leads', '/crm/leads', Permission.crmLeadView),
      ('HRM Employees', '/hrm/employees', Permission.hrmEmployeeView),
      ('Inventory Products', '/inventory/products', Permission.inventoryProductView),
      ('Billing Invoices', '/billing/invoices', Permission.billingInvoiceView),
      ('Accounting Expenses', '/accounting/expenses', Permission.accountingExpenseView),
      ('Business Branches', '/business/branches', Permission.businessBranchView),
    ];

    final allowedModules =
        modules.where((module) => rbac.can(module.$3)).toList();

    return AppScaffold(
      title: 'Enterprise Modules',
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: allowedModules.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final module = allowedModules[index];

          return Card(
            child: ListTile(
              leading: const Icon(Icons.apps),
              title: Text(module.$1),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.go(module.$2),
            ),
          );
        },
      ),
    );
  }
}
