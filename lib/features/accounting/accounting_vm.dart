import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/generic_crud/crud_form_vm.dart';
import '../../core/generic_crud/crud_list_vm.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'accounting_repository.dart';
import 'models/expense.dart';

class ExpensesListVM extends CrudListVM<Expense> {
  @override
  Future<Result<PagedResult<Expense>, AppException>> fetchPage(
    int page, {
    String? search,
  }) {
    return ref.read(accountingRepositoryProvider).getExpenses(
          page: page,
          search: search,
        );
  }
}

final expensesListProvider =
    AsyncNotifierProvider.autoDispose<CrudListVM<Expense>, PagedResult<Expense>>(
  ExpensesListVM.new,
);

class ExpenseFormVM extends CrudFormVM<Expense> {
  @override
  Expense get emptyItem => const Expense(
        id: '',
        category: '',
        amountMinor: 0,
        date: '',
        status: 'Pending',
      );

  @override
  Future<Result<Expense, AppException>> fetchItem(String id) {
    return ref.read(accountingRepositoryProvider).getExpense(id);
  }

  @override
  Future<Result<Expense, AppException>> saveItem(Expense item) {
    return ref.read(accountingRepositoryProvider).saveExpense(item);
  }
}

final expenseFormProvider =
    AsyncNotifierProvider.autoDispose.family<CrudFormVM<Expense>, Expense?, String>(
  ExpenseFormVM.new,
);
