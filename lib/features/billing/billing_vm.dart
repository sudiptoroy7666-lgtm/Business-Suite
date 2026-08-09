import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/generic_crud/crud_form_vm.dart';
import '../../core/generic_crud/crud_list_vm.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'billing_repository.dart';
import 'models/invoice.dart';

class InvoicesListVM extends CrudListVM<Invoice> {
  @override
  Future<Result<PagedResult<Invoice>, AppException>> fetchPage(
    int page, {
    String? search,
  }) {
    return ref.read(billingRepositoryProvider).getInvoices(
          page: page,
          search: search,
        );
  }
}

final invoicesListProvider =
    AsyncNotifierProvider.autoDispose<CrudListVM<Invoice>, PagedResult<Invoice>>(
  InvoicesListVM.new,
);

class InvoiceFormVM extends CrudFormVM<Invoice> {
  @override
  Invoice get emptyItem => const Invoice(
        id: '',
        customerName: '',
        amountMinor: 0,
        status: 'Pending',
        dueDate: '',
      );

  @override
  Future<Result<Invoice, AppException>> fetchItem(String id) {
    return ref.read(billingRepositoryProvider).getInvoice(id);
  }

  @override
  Future<Result<Invoice, AppException>> saveItem(Invoice item) {
    return ref.read(billingRepositoryProvider).saveInvoice(item);
  }
}

final invoiceFormProvider =
    AsyncNotifierProvider.autoDispose.family<CrudFormVM<Invoice>, Invoice?, String>(
  InvoiceFormVM.new,
);
