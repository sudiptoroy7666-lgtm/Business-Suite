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
import '../../core/rbac/permission.dart';
import '../../core/rbac/permission_guard.dart';
import '../../core/rbac/rbac_service.dart';
import 'accounting_vm.dart';
import 'models/expense.dart';

class ExpensesListScreen extends ConsumerWidget {
  const ExpensesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canCreate =
        ref.watch(rbacServiceProvider).can(Permission.accountingExpenseCreate);

    return CrudListScreen<Expense>(
      provider: expensesListProvider,
      title: 'Accounting Expenses',
      rowKey: (e) => e.id,
      searchable: true,
      columns: [
        ColumnSpec('Category', _expenseCategory),
        ColumnSpec('Amount', _expenseAmount),
        ColumnSpec('Date', _expenseDate),
        ColumnSpec('Status', _expenseStatus),
      ],
      onRowTap: (e) => context.push('/accounting/expenses/${e.id}'),
      onCreate:
          canCreate ? () => context.push('/accounting/expenses/new') : null,
    );
  }

  static String _expenseCategory(Expense e) => e.category;
  static String _expenseAmount(Expense e) => '\$${(e.amountMinor / 100).toStringAsFixed(2)}';
  static String _expenseDate(Expense e) => e.date;
  static String _expenseStatus(Expense e) => e.status;
}

class ExpenseFormScreen extends ConsumerStatefulWidget {
  final String id;

  const ExpenseFormScreen({
    super.key,
    required this.id,
  });

  @override
  ConsumerState<ExpenseFormScreen> createState() => _ExpenseFormScreenState();
}

class _ExpenseFormScreenState extends ConsumerState<ExpenseFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _categoryController;
  late final TextEditingController _amountController;
  late final TextEditingController _dateController;
  late final TextEditingController _statusController;

  bool _initialized = false;

  @override
  void initState() {
    super.initState();

    _categoryController = TextEditingController();
    _amountController = TextEditingController();
    _dateController = TextEditingController();
    _statusController = TextEditingController();
  }

  @override
  void dispose() {
    _categoryController.dispose();
    _amountController.dispose();
    _dateController.dispose();
    _statusController.dispose();
    super.dispose();
  }

  void _initializeIfNeeded(Expense? item) {
    if (_initialized || item == null) return;

    _categoryController.text = item.category;
    _amountController.text = item.amountMinor.toString();
    _dateController.text = item.date;
    _statusController.text = item.status;

    _initialized = true;
  }

  @override
  Widget build(BuildContext context) {
    final requiredPermission = widget.id.isEmpty
        ? Permission.accountingExpenseCreate
        : Permission.accountingExpenseEdit;

    final canSave = ref.watch(rbacServiceProvider).can(requiredPermission);

    return CrudFormScreen<Expense>(
      provider: expenseFormProvider,
      id: widget.id,
      title: widget.id.isEmpty ? 'New Expense' : 'Edit Expense',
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
                  controller: _categoryController,
                  label: 'Category',
                  validator: (value) => value == null || value.isEmpty
                      ? 'Category is required'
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
                  controller: _dateController,
                  label: 'Date (YYYY-MM-DD)',
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _statusController,
                  label: 'Status',
                ),
                const SizedBox(height: 32),
                AppButton(
                  text: 'Save Expense',
                  onPressed: !canSave
                      ? null
                      : () async {
                          if (!_formKey.currentState!.validate()) return;

                          final updatedExpense = Expense(
                            id: widget.id,
                            category: _categoryController.text.trim(),
                            amountMinor:
                                int.tryParse(_amountController.text.trim()) ?? 0,
                            date: _dateController.text.trim(),
                            status: _statusController.text.trim(),
                          );

                          final Result<Expense, AppException> result =
                              await onSubmit(updatedExpense);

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
