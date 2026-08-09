import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/generic_crud/crud_form_vm.dart';
import '../../core/generic_crud/crud_list_vm.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'crm_repository.dart';
import 'models/lead.dart';

class LeadsListVM extends CrudListVM<Lead> {
  @override
  Future<Result<PagedResult<Lead>, AppException>> fetchPage(
    int page, {
    String? search,
  }) {
    return ref.read(crmRepositoryProvider).getLeads(
          page: page,
          search: search,
        );
  }
}

final leadsListProvider =
    AsyncNotifierProvider.autoDispose<CrudListVM<Lead>, PagedResult<Lead>>(
  LeadsListVM.new,
);

class LeadFormVM extends CrudFormVM<Lead> {
  @override
  Lead get emptyItem => const Lead(
        id: '',
        name: '',
        company: '',
        stage: 'New',
      );

  @override
  Future<Result<Lead, AppException>> fetchItem(String id) {
    return ref.read(crmRepositoryProvider).getLead(id);
  }

  @override
  Future<Result<Lead, AppException>> saveItem(Lead item) {
    return ref.read(crmRepositoryProvider).saveLead(item);
  }
}

final leadFormProvider =
    AsyncNotifierProvider.autoDispose.family<CrudFormVM<Lead>, Lead?, String>(
  LeadFormVM.new,
);
