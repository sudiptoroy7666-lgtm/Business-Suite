import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/generic_crud/column_spec.dart';
import '../../core/generic_crud/crud_form_screen.dart';
import '../../core/generic_crud/crud_list_screen.dart';
import '../../core/rbac/permission.dart';
import '../../core/rbac/permission_guard.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/app_dropdown.dart';
import '../../core/widgets/app_text_field.dart';
import 'industrial_accounting_vm.dart';
import 'models/industrial_expense.dart';

class IndustrialExpensesListScreen extends ConsumerWidget {
  const IndustrialExpensesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canCreate = ref.watch(rbacServiceProvider).can(Permission.indAcctCreate);

    return AppScaffold(
      title: 'Industrial Expenses',
      showBackButton: true,
      floatingActionButton: canCreate
          ? FloatingActionButton(
              onPressed: () => context.push('/industrial/expenses/new'),
              child: const Icon(Icons.add),
            )
          : null,
      child: CrudListScreen<IndustrialExpense>(
        provider: industrialExpensesListProvider,
        title: 'Industrial Expenses',
        rowKey: (expense) => expense.id,
        searchable: true,
        columns: const [
          ColumnSpec('Description', _description),
          ColumnSpec('Category', _category),
          ColumnSpec('Cost Center', _costCenter),
          ColumnSpec('Amount', _amount),
          ColumnSpec('Date', _expenseDate),
          ColumnSpec('Status', _status),
        ],
        onRowTap: (expense) => context.push('/industrial/expenses/${expense.id}'),
        onCreate: canCreate ? () => context.push('/industrial/expenses/new') : null,
      ),
    );
  }

  static String _description(IndustrialExpense e) => e.description;
  static String _category(IndustrialExpense e) => e.category;
  static String _costCenter(IndustrialExpense e) => e.costCenter;
  static String _amount(IndustrialExpense e) => '${e.amountMinor}';
  static String _expenseDate(IndustrialExpense e) => DateFormat.yMMMd().format(e.expenseDate);
  static String _status(IndustrialExpense e) => e.approvalStatus;
}

class IndustrialExpenseFormScreen extends ConsumerStatefulWidget {
  final String id;
  const IndustrialExpenseFormScreen({super.key, required this.id});

  @override
  ConsumerState<IndustrialExpenseFormScreen> createState() => _IndustrialExpenseFormScreenState();
}

class _IndustrialExpenseFormScreenState extends ConsumerState<IndustrialExpenseFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _descriptionCtrl;
  late final TextEditingController _categoryCtrl;
  late final TextEditingController _costCenterCtrl;
  late final TextEditingController _assetTagCtrl;
  late final TextEditingController _amountCtrl;
  late final TextEditingController _expenseDateCtrl;
  late final TextEditingController _vendorCtrl;
  late final TextEditingController _invoiceRefCtrl;

  String _selectedApproval = 'Pending';
  bool _initialized = false;

  static const _statuses = ['Pending', 'Approved', 'Rejected'];

  @override
  void initState() {
    super.initState();
    _descriptionCtrl = TextEditingController();
    _categoryCtrl = TextEditingController();
    _costCenterCtrl = TextEditingController();
    _assetTagCtrl = TextEditingController();
    _amountCtrl = TextEditingController();
    _expenseDateCtrl = TextEditingController();
    _vendorCtrl = TextEditingController();
    _invoiceRefCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _descriptionCtrl.dispose();
    _categoryCtrl.dispose();
    _costCenterCtrl.dispose();
    _assetTagCtrl.dispose();
    _amountCtrl.dispose();
    _expenseDateCtrl.dispose();
    _vendorCtrl.dispose();
    _invoiceRefCtrl.dispose();
    super.dispose();
  }

  void _initializeIfNeeded(IndustrialExpense? item) {
    if (_initialized || item == null) return;
    _descriptionCtrl.text = item.description;
    _categoryCtrl.text = item.category;
    _costCenterCtrl.text = item.costCenter;
    _assetTagCtrl.text = item.assetTag;
    _amountCtrl.text = '${item.amountMinor}';
    _expenseDateCtrl.text = DateFormat.yMMMd().format(item.expenseDate);
    _vendorCtrl.text = item.vendor;
    _invoiceRefCtrl.text = item.invoiceRef;
    _selectedApproval = item.approvalStatus;
    _initialized = true;
  }

  @override
  Widget build(BuildContext context) {
    final requiredPermission = widget.id.isEmpty ? Permission.indAcctCreate : Permission.indAcctEdit;
    final canSave = ref.watch(rbacServiceProvider).can(requiredPermission);

    return CrudFormScreen<IndustrialExpense>(
      provider: industrialExpenseFormProvider,
      id: widget.id,
      title: widget.id.isEmpty ? 'New Expense' : 'Edit Expense',
      builder: (context, item, onSubmit) {
        _initializeIfNeeded(item);

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                _SectionCard(
                  title: 'Expense Details',
                  child: Column(
                    children: [
                      AppTextField(
                        controller: _descriptionCtrl,
                        label: 'Description',
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _categoryCtrl,
                        label: 'Category',
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _costCenterCtrl,
                        label: 'Cost Center',
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _assetTagCtrl,
                        label: 'Asset Tag',
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _amountCtrl,
                        label: 'Amount',
                        keyboardType: TextInputType.number,
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _expenseDateCtrl,
                        label: 'Expense Date',
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _vendorCtrl,
                        label: 'Vendor',
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _invoiceRefCtrl,
                        label: 'Invoice Ref',
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppDropdown<String>(
                        label: 'Approval Status',
                        value: _selectedApproval,
                        items: _statuses.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                        onChanged: (v) => setState(() => _selectedApproval = v ?? 'Pending'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                AppButton(
                  text: 'Save Expense',
                  onPressed: !canSave
                      ? null
                      : () async {
                          if (!_formKey.currentState!.validate()) return;
                          final expenseDate = DateFormat.yMMMd().tryParse(_expenseDateCtrl.text.trim()) ?? DateTime.now();
                          final updated = IndustrialExpense(
                            id: widget.id,
                            description: _descriptionCtrl.text.trim(),
                            category: _categoryCtrl.text.trim(),
                            costCenter: _costCenterCtrl.text.trim(),
                            assetTag: _assetTagCtrl.text.trim(),
                            amountMinor: int.tryParse(_amountCtrl.text) ?? 0,
                            expenseDate: expenseDate,
                            approvalStatus: _selectedApproval,
                            vendor: _vendorCtrl.text.trim(),
                            invoiceRef: _invoiceRefCtrl.text.trim(),
                          );
                          final result = await onSubmit(updated);
                          if (result.isSuccess && mounted) context.pop();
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

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _SectionCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}


