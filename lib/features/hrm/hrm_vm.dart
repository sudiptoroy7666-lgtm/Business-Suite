import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/generic_crud/crud_form_vm.dart';
import '../../core/generic_crud/crud_list_vm.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'hrm_repository.dart';
import 'models/employee.dart';

class EmployeesListVM extends CrudListVM<Employee> {
  @override
  Future<Result<PagedResult<Employee>, AppException>> fetchPage(
    int page, {
    String? search,
  }) {
    return ref.read(hrmRepositoryProvider).getEmployees(
          page: page,
          search: search,
        );
  }
}

final employeesListProvider =
    AsyncNotifierProvider.autoDispose<CrudListVM<Employee>, PagedResult<Employee>>(
  EmployeesListVM.new,
);

class EmployeeFormVM extends CrudFormVM<Employee> {
  @override
  Employee get emptyItem => const Employee(
        id: '',
        name: '',
        department: '',
        role: '',
      );

  @override
  Future<Result<Employee, AppException>> fetchItem(String id) {
    return ref.read(hrmRepositoryProvider).getEmployee(id);
  }

  @override
  Future<Result<Employee, AppException>> saveItem(Employee item) {
    return ref.read(hrmRepositoryProvider).saveEmployee(item);
  }
}

final employeeFormProvider =
    AsyncNotifierProvider.autoDispose.family<CrudFormVM<Employee>, Employee?, String>(
  EmployeeFormVM.new,
);
