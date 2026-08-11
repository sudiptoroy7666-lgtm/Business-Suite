import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/generic_crud/crud_form_vm.dart';
import '../../core/generic_crud/crud_list_vm.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'manufacturing_hrm_repository.dart';
import 'models/factory_worker.dart';

class FactoryWorkersListVM extends CrudListVM<FactoryWorker> {
  @override
  Future<Result<PagedResult<FactoryWorker>, AppException>> fetchPage(
    int page, {
    String? search,
  }) {
    return ref.read(manufacturingHrmRepositoryProvider).getWorkers(
          page: page,
          search: search,
        );
  }
}

final factoryWorkersListProvider =
    AsyncNotifierProvider.autoDispose<CrudListVM<FactoryWorker>, PagedResult<FactoryWorker>>(
  FactoryWorkersListVM.new,
);

class FactoryWorkerFormVM extends CrudFormVM<FactoryWorker> {
  @override
  FactoryWorker get emptyItem => FactoryWorker(
        id: '',
        fullName: '',
        workerBadgeId: '',
        department: 'Assembly',
        shiftType: 'Day',
        employmentType: 'Full-time',
        designation: 'Line Operator',
        dailyRateMinor: 0,
        status: 'Active',
        joinDate: DateTime(1970, 1, 1),
      );

  @override
  Future<Result<FactoryWorker, AppException>> fetchItem(String id) {
    return ref.read(manufacturingHrmRepositoryProvider).getWorker(id);
  }

  @override
  Future<Result<FactoryWorker, AppException>> saveItem(FactoryWorker item) {
    return ref.read(manufacturingHrmRepositoryProvider).saveWorker(item);
  }
}

final factoryWorkerFormProvider =
    AsyncNotifierProvider.autoDispose.family<CrudFormVM<FactoryWorker>, FactoryWorker?, String>(
  FactoryWorkerFormVM.new,
);
