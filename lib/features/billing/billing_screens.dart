import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/generic_crud/crud_list_screen.dart';
import '../../core/generic_crud/crud_form_screen.dart';
import '../../core/generic_crud/column_spec.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/money_text.dart';
import '../../core/rbac/permission.dart';
import '../../core/rbac/permission_guard.dart';
import '../../core/rbac/rbac_service.dart';
import 'billing_vm.dart';
import 'models/invoice.dart';

class InvoicesListScreen extends ConsumerWidget {
  const InvoicesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canCreate =
        ref.watch(rbacServiceProvider).can(Permission.billingInvoiceCreate);

    return CrudListScreen<Invoice>(
      provider: invoicesListProvider,
      title: 'Billing Invoices',
      rowKey: (i) => i.id,
      searchable: true,
      columns: [
        ColumnSpec('Customer', _invoiceCustomer),
        ColumnSpec('Amount', _invoiceAmount),
        ColumnSpec('Status', _invoiceStatus),
        ColumnSpec('Due', _invoiceDue),
      ],
      onRowTap: (i) => context.push('/billing/invoices/${i.id}'),
      onCreate: canCreate ? () => context.push('/billing/invoices/new') : null,
    );
  }

  static String _invoiceCustomer(Invoice i) => i.customerName;
  static String _invoiceAmount(Invoice i) => '\$${(i.amountMinor / 100).toStringAsFixed(2)}';
  static String _invoiceStatus(Invoice i) => i.status;
  static String _invoiceDue(Invoice i) => i.dueDate;
}

class InvoiceFormScreen extends ConsumerStatefulWidget {
  final String id;

  const InvoiceFormScreen({
    super.key,
    required this.id,
  });

  @override
  ConsumerState<InvoiceFormScreen> createState() => _InvoiceFormScreenState();
}

class _InvoiceFormScreenState extends ConsumerState<InvoiceFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _customerController;
  late final TextEditingController _amountController;
  late final TextEditingController _statusController;
  late final TextEditingController _dueController;

  bool _initialized = false;

  @override
  void initState() {
    super.initState();

    _customerController = TextEditingController();
    _amountController = TextEditingController();
    _statusController = TextEditingController();
    _dueController = TextEditingController();
  }

  @override
  void dispose() {
    _customerController.dispose();
    _amountController.dispose();
    _statusController.dispose();
    _dueController.dispose();
    super.dispose();
  }

  void _initializeIfNeeded(Invoice? item) {
    if (_initialized || item == null) return;

    _customerController.text = item.customerName;
    _amountController.text = item.amountMinor.toString();
    _statusController.text = item.status;
    _dueController.text = item.dueDate;

    _initialized = true;
  }

  @override
  Widget build(BuildContext context) {
    final requiredPermission = widget.id.isEmpty
        ? Permission.billingInvoiceCreate
        : Permission.billingInvoiceEdit;

    final canSave = ref.watch(rbacServiceProvider).can(requiredPermission);

    return CrudFormScreen<Invoice>(
      provider: invoiceFormProvider,
      id: widget.id,
      title: widget.id.isEmpty ? 'New Invoice' : 'Edit Invoice',
      builder: (context, item, onSubmit) {
        _initializeIfNeeded(item);

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  controller: _customerController,
                  label: 'Customer Name',
                  validator: (value) => value == null || value.isEmpty
                      ? 'Customer name is required'
                      : null,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _amountController,
                  label: 'Amount (cents)',
                  keyboardType: TextInputType.number,
                  validator: (value) => value == null || value.isEmpty
                      ? 'Amount is required'
                      : null,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _statusController,
                  label: 'Status (e.g. Pending, Paid)',
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _dueController,
                  label: 'Due Date (YYYY-MM-DD)',
                ),
                const SizedBox(height: 32),
                AppButton(
                  text: 'Save Invoice',
                  onPressed: !canSave
                      ? null
                      : () async {
                          if (!_formKey.currentState!.validate()) return;

                          final updatedInvoice = Invoice(
                            id: widget.id,
                            customerName: _customerController.text.trim(),
                            amountMinor:
                                int.tryParse(_amountController.text.trim()) ?? 0,
                            status: _statusController.text.trim(),
                            dueDate: _dueController.text.trim(),
                          );

                          final Result<Invoice, AppException> result =
                              await onSubmit(updatedInvoice);

                          if (result.isSuccess && mounted) {
                            context.pop();
                          }
                        },
                ),
                if (!canSave)
                  const Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: Text(
                      'You do not have permission to save this record.',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
