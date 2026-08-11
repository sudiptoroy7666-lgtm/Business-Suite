import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/generic_crud/crud_form_vm.dart';
import '../../core/generic_crud/crud_list_vm.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'hospital_billing_repository.dart';
import 'models/patient_bill.dart';

class PatientBillsListVM extends CrudListVM<PatientBill> {
  @override
  Future<Result<PagedResult<PatientBill>, AppException>> fetchPage(
    int page, {
    String? search,
  }) {
    return ref.read(hospitalBillingRepositoryProvider).getPatientBills(
          page: page,
          search: search,
        );
  }
}

final patientBillsListProvider =
    AsyncNotifierProvider.autoDispose<CrudListVM<PatientBill>, PagedResult<PatientBill>>(
  PatientBillsListVM.new,
);

class PatientBillFormVM extends CrudFormVM<PatientBill> {
  @override
  PatientBill get emptyItem => PatientBill(
        id: '',
        patientName: '',
        medicalRecordNumber: '',
        wardType: 'General',
        procedureCode: '',
        procedureName: '',
        amountMinor: 0,
        billingDate: DateTime(1970, 1, 1),
        status: 'Pending',
        insuranceProvider: '',
        insuranceCoveragePercent: 0,
        attendingDoctor: '',
      );

  @override
  Future<Result<PatientBill, AppException>> fetchItem(String id) {
    return ref.read(hospitalBillingRepositoryProvider).getPatientBill(id);
  }

  @override
  Future<Result<PatientBill, AppException>> saveItem(PatientBill item) {
    return ref.read(hospitalBillingRepositoryProvider).savePatientBill(item);
  }
}

final patientBillFormProvider =
    AsyncNotifierProvider.autoDispose.family<CrudFormVM<PatientBill>, PatientBill?, String>(
  PatientBillFormVM.new,
);
