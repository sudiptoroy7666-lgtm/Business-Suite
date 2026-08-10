import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/generic_crud/crud_form_vm.dart';
import '../../core/generic_crud/crud_list_vm.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'models/distributor_lead.dart';
import 'seed_crm_repository.dart';

class DistributorLeadsListVM extends CrudListVM<DistributorLead> {
  @override
  Future<Result<PagedResult<DistributorLead>, AppException>> fetchPage(
    int page, {
    String? search,
  }) {
    return ref.read(seedCrmRepositoryProvider).getDistributorLeads(
          page: page,
          search: search,
        );
  }
}

final distributorLeadsListProvider =
    AsyncNotifierProvider.autoDispose<CrudListVM<DistributorLead>, PagedResult<DistributorLead>>(
  DistributorLeadsListVM.new,
);

class DistributorLeadFormVM extends CrudFormVM<DistributorLead> {
  @override
  DistributorLead get emptyItem => const DistributorLead(
        id: '',
        businessName: '',
        contactPerson: '',
        phone: '',
        region: 'North Zone',
        seedCategory: 'Hybrid Maize',
        estimatedVolumeKg: 0,
        status: 'New',
      );

  @override
  Future<Result<DistributorLead, AppException>> fetchItem(String id) {
    return ref.read(seedCrmRepositoryProvider).getDistributorLead(id);
  }

  @override
  Future<Result<DistributorLead, AppException>> saveItem(DistributorLead item) {
    return ref.read(seedCrmRepositoryProvider).saveDistributorLead(item);
  }
}

final distributorLeadFormProvider =
    AsyncNotifierProvider.autoDispose.family<CrudFormVM<DistributorLead>, DistributorLead?, String>(
  DistributorLeadFormVM.new,
);
