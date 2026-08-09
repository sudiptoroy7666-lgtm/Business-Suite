import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/auth/auth_controller.dart';
import '../../core/rbac/permission.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  Future<void> _login(BuildContext context, WidgetRef ref) async {
    await ref.read(authControllerProvider.notifier).login(
      'mock_access_token',
      'mock_refresh_token',
      const [
        // CRM
        Permission.crmLeadView,
        Permission.crmLeadCreate,
        Permission.crmLeadEdit,

        // HRM
        Permission.hrmEmployeeView,
        Permission.hrmEmployeeCreate,
        Permission.hrmEmployeeEdit,

        // Inventory
        Permission.inventoryProductView,
        Permission.inventoryProductCreate,
        Permission.inventoryProductEdit,

        // Billing
        Permission.billingInvoiceView,
        Permission.billingInvoiceCreate,
        Permission.billingInvoiceEdit,

        // Accounting
        Permission.accountingExpenseView,
        Permission.accountingExpenseCreate,
        Permission.accountingExpenseEdit,

        // Business
        Permission.businessBranchView,
        Permission.businessBranchCreate,
        Permission.businessBranchEdit,

        // POS
        Permission.posTerminalView,
        Permission.posSaleCreate,
        Permission.posSalesView,
        Permission.posSaleRefund,
      ],
      'business_1',
      'branch_1',
    );

    if (context.mounted) {
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Backend is mocked.\nTap below to authenticate with full permissions.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => _login(context, ref),
              child: const Text('Mock Login'),
            ),
          ],
        ),
      ),
    );
  }
}
