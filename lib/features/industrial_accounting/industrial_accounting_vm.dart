import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/generic_crud/crud_form_vm.dart';
import '../../core/generic_crud/crud_list_vm.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'industrial_accounting_repository.dart';
import 'models/industrial_expense.dart';

class IndustrialExpensesListVM extends CrudListVM<IndustrialExpense> {
  @override
  Future<Result<PagedResult<IndustrialExpense>, AppException>> fetchPage(
    int page, {
    String? search,
  }) {
    return ref.read(industrialAccountingRepositoryProvider).getExpenses(
          page: page,
          search: search,
        );
  }
}

final industrialExpensesListProvider =
    AsyncNotifierProvider.autoDispose<CrudListVM<IndustrialExpense>, PagedResult<IndustrialExpense>>(
  IndustrialExpensesListVM.new,
);

class IndustrialExpenseFormVM extends CrudFormVM<IndustrialExpense> {
  @override
  IndustrialExpense get emptyItem => IndustrialExpense(
        id: '',
        description: '',
        category: 'Raw Materials',
        costCenter: '',
        assetTag: '',
        amountMinor: 0,
        expenseDate: DateTime(1970, 1, 1),
        approvalStatus: 'Pending',
        vendor: '',
        invoiceRef: '',
      );

  @override
  Future<Result<IndustrialExpense, AppException>> fetchItem(String id) {
    return ref.read(industrialAccountingRepositoryProvider).getExpense(id);
  }

  @override
  Future<Result<IndustrialExpense, AppException>> saveItem(IndustrialExpense item) {
    return ref.read(industrialAccountingRepositoryProvider).saveExpense(item);
  }
}

final industrialExpenseFormProvider =
    AsyncNotifierProvider.autoDispose.family<CrudFormVM<IndustrialExpense>, IndustrialExpense?, String>(
  IndustrialExpenseFormVM.new,
);
