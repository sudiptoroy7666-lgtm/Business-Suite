// lib/features/industrial_accounting/industrial_accounting_screens.dart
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
import '../../core/widgets/form_section.dart';
import '../../app/theme.dart';
import 'industrial_accounting_vm.dart';
import 'models/industrial_expense.dart';

class IndustrialExpensesListScreen extends ConsumerWidget {
  const IndustrialExpensesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canCreate = ref.watch(rbacServiceProvider).can(Permission.indAcctCreate);

    return CrudListScreen<IndustrialExpense>(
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

    );
  }

  static String _description(IndustrialExpense e) => e.description;
  static String _category(IndustrialExpense e) => e.category;
  static String _costCenter(IndustrialExpense e) => e.costCenter;
  static String _amount(IndustrialExpense e) => '\$${(e.amountMinor / 100).toStringAsFixed(2)}';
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

        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FormSection(
                title: 'Expense Details',
                description: 'Basic information about the expense',
                children: [
                  AppTextField(
                    controller: _descriptionCtrl,
                    label: 'Description',
                    prefixIcon: const Icon(Icons.description_rounded),
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _categoryCtrl,
                          label: 'Category',
                          prefixIcon: const Icon(Icons.category_rounded),
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppTextField(
                          controller: _costCenterCtrl,
                          label: 'Cost Center',
                          prefixIcon: const Icon(Icons.account_balance_rounded),
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                    ],
                  ),
                  AppTextField(
                    controller: _assetTagCtrl,
                    label: 'Asset Tag',
                    prefixIcon: const Icon(Icons.label_rounded),
                  ),
                ],
              ),

              FormSection(
                title: 'Financial Information',
                description: 'Amount and date details',
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _amountCtrl,
                          label: 'Amount (Minor Units)',
                          prefixIcon: const Icon(Icons.attach_money_rounded),
                          keyboardType: TextInputType.number,
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppTextField(
                          controller: _expenseDateCtrl,
                          label: 'Expense Date',
                          prefixIcon: const Icon(Icons.calendar_today_rounded),
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              FormSection(
                title: 'Vendor & Approval',
                description: 'Vendor information and approval status',
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _vendorCtrl,
                          label: 'Vendor',
                          prefixIcon: const Icon(Icons.store_rounded),
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppTextField(
                          controller: _invoiceRefCtrl,
                          label: 'Invoice Ref',
                          prefixIcon: const Icon(Icons.receipt_long_rounded),
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                    ],
                  ),
                  AppDropdown<String>(
                    label: 'Approval Status',
                    prefixIcon: const Icon(Icons.verified_rounded),
                    value: _selectedApproval,
                    items: _statuses.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                    onChanged: (v) => setState(() => _selectedApproval = v ?? 'Pending'),
                  ),
                ],
              ),

              const SizedBox(height: 24),
              AppButton(
                text: 'Save Expense',
                variant: AppButtonVariant.gradient,
                fullWidth: true,
                icon: Icons.save_rounded,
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
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    'You do not have permission to save this record.',
                    style: TextStyle(color: AppTheme.error, fontSize: 13),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}