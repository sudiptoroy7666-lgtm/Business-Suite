import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/generic_crud/crud_form_vm.dart';
import '../../core/generic_crud/crud_list_vm.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'diagnostic_admin_repository.dart';
import 'models/lab_center.dart';

class LabCentersListVM extends CrudListVM<LabCenter> {
  @override
  Future<Result<PagedResult<LabCenter>, AppException>> fetchPage(
    int page, {
    String? search,
  }) {
    return ref.read(diagnosticAdminRepositoryProvider).getLabCenters(
          page: page,
          search: search,
        );
  }
}

final labCentersListProvider =
    AsyncNotifierProvider.autoDispose<CrudListVM<LabCenter>, PagedResult<LabCenter>>(
  LabCentersListVM.new,
);

class LabCenterFormVM extends CrudFormVM<LabCenter> {
  @override
  LabCenter get emptyItem => const LabCenter(
        id: '',
        centerName: '',
        centerType: 'General',
        location: '',
        labDirector: '',
        machinesActive: 0,
        machinesTotal: 0,
        dailyTestCapacity: 0,
        currentDailyVolume: 0,
        operationalStatus: 'Operational',
        phone: '',
      );

  @override
  Future<Result<LabCenter, AppException>> fetchItem(String id) {
    return ref.read(diagnosticAdminRepositoryProvider).getLabCenter(id);
  }

  @override
  Future<Result<LabCenter, AppException>> saveItem(LabCenter item) {
    return ref.read(diagnosticAdminRepositoryProvider).saveLabCenter(item);
  }
}

final labCenterFormProvider =
    AsyncNotifierProvider.autoDispose.family<CrudFormVM<LabCenter>, LabCenter?, String>(
  LabCenterFormVM.new,
);
