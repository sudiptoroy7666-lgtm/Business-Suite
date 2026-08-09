import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/generic_crud/crud_form_vm.dart';
import '../../core/generic_crud/crud_list_vm.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'business_repository.dart';
import 'models/branch.dart';

class BranchesListVM extends CrudListVM<Branch> {
  @override
  Future<Result<PagedResult<Branch>, AppException>> fetchPage(
    int page, {
    String? search,
  }) {
    return ref.read(businessRepositoryProvider).getBranches(
          page: page,
          search: search,
        );
  }
}

final branchesListProvider =
    AsyncNotifierProvider.autoDispose<CrudListVM<Branch>, PagedResult<Branch>>(
  BranchesListVM.new,
);

class BranchFormVM extends CrudFormVM<Branch> {
  @override
  Branch get emptyItem => const Branch(
        id: '',
        name: '',
        location: '',
        managerName: '',
      );

  @override
  Future<Result<Branch, AppException>> fetchItem(String id) {
    return ref.read(businessRepositoryProvider).getBranch(id);
  }

  @override
  Future<Result<Branch, AppException>> saveItem(Branch item) {
    return ref.read(businessRepositoryProvider).saveBranch(item);
  }
}

final branchFormProvider =
    AsyncNotifierProvider.autoDispose.family<CrudFormVM<Branch>, Branch?, String>(
  BranchFormVM.new,
);
