import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'hospital_billing_api.dart';
import 'models/patient_bill.dart';

part 'hospital_billing_repository.g.dart';

abstract class HospitalBillingRepository {
  Future<Result<PagedResult<PatientBill>, AppException>> getPatientBills({
    required int page,
    String? search,
  });
  Future<Result<PatientBill, AppException>> getPatientBill(String id);
  Future<Result<PatientBill, AppException>> savePatientBill(PatientBill bill);
}

class RealHospitalBillingRepository implements HospitalBillingRepository {
  final HospitalBillingApi _api;
  RealHospitalBillingRepository(Dio dio) : _api = HospitalBillingApi(dio);

  @override
  Future<Result<PagedResult<PatientBill>, AppException>> getPatientBills({
    required int page,
    String? search,
  }) async {
    try {
      final response = await _api.getPatientBills(page, 20, search: search);
      final meta = response.meta!;
      return Success(PagedResult(
        items: response.data,
        page: meta.page,
        pageSize: meta.pageSize,
        total: meta.total,
        hasMore: meta.hasMore,
      ));
    } catch (e) {
      return Failure(toAppException(e));
    }
  }

  @override
  Future<Result<PatientBill, AppException>> getPatientBill(String id) async {
    try {
      final response = await _api.getPatientBill(id);
      return Success(response.data);
    } catch (e) {
      return Failure(toAppException(e));
    }
  }

  @override
  Future<Result<PatientBill, AppException>> savePatientBill(PatientBill bill) async {
    try {
      final response = bill.id.isEmpty
          ? await _api.createPatientBill(bill)
          : await _api.updatePatientBill(bill.id, bill);
      return Success(response.data);
    } catch (e) {
      return Failure(toAppException(e));
    }
  }
}

class MockHospitalBillingRepository implements HospitalBillingRepository {
  final List<PatientBill> _bills = [
    PatientBill(id: '1', patientName: 'Arun Mehta', medicalRecordNumber: 'MRN-001', wardType: 'General', procedureCode: 'PRC-001', procedureName: 'Appendectomy', amountMinor: 150000, currency: 'USD', billingDate: DateTime(2024, 1, 10), status: 'Paid', insuranceProvider: 'HealthFirst', insuranceCoveragePercent: 80, attendingDoctor: 'Dr. Sharma'),
    PatientBill(id: '2', patientName: 'Neha Kapoor', medicalRecordNumber: 'MRN-002', wardType: 'ICU', procedureCode: 'PRC-002', procedureName: 'Coronary Bypass', amountMinor: 850000, currency: 'USD', billingDate: DateTime(2024, 1, 12), status: 'Pending', insuranceProvider: 'CarePlus', insuranceCoveragePercent: 90, attendingDoctor: 'Dr. Singh'),
    PatientBill(id: '3', patientName: 'Rahul Verma', medicalRecordNumber: 'MRN-003', wardType: 'Private', procedureCode: 'PRC-003', procedureName: 'Knee Replacement', amountMinor: 450000, currency: 'USD', billingDate: DateTime(2024, 1, 15), status: 'Paid', insuranceProvider: 'HealthFirst', insuranceCoveragePercent: 75, attendingDoctor: 'Dr. Reddy'),
    PatientBill(id: '4', patientName: 'Priya Nair', medicalRecordNumber: 'MRN-004', wardType: 'General', procedureCode: 'PRC-004', procedureName: 'C-Section', amountMinor: 120000, currency: 'USD', billingDate: DateTime(2024, 1, 18), status: 'Insurance', insuranceProvider: 'MediGuard', insuranceCoveragePercent: 85, attendingDoctor: 'Dr. Iyer'),
    PatientBill(id: '5', patientName: 'Karan Singh', medicalRecordNumber: 'MRN-005', wardType: 'Emergency', procedureCode: 'PRC-005', procedureName: 'Fracture Repair', amountMinor: 95000, currency: 'USD', billingDate: DateTime(2024, 1, 20), status: 'Pending', insuranceProvider: 'CarePlus', insuranceCoveragePercent: 80, attendingDoctor: 'Dr. Kapoor'),
    PatientBill(id: '6', patientName: 'Sneha Joshi', medicalRecordNumber: 'MRN-006', wardType: 'Private', procedureCode: 'PRC-006', procedureName: 'Gallbladder Removal', amountMinor: 280000, currency: 'USD', billingDate: DateTime(2024, 2, 1), status: 'Paid', insuranceProvider: 'HealthFirst', insuranceCoveragePercent: 70, attendingDoctor: 'Dr. Sharma'),
    PatientBill(id: '7', patientName: 'Vikram Rao', medicalRecordNumber: 'MRN-007', wardType: 'ICU', procedureCode: 'PRC-007', procedureName: 'Stroke Treatment', amountMinor: 620000, currency: 'USD', billingDate: DateTime(2024, 2, 5), status: 'Insurance', insuranceProvider: 'MediGuard', insuranceCoveragePercent: 95, attendingDoctor: 'Dr. Singh'),
    PatientBill(id: '8', patientName: 'Anjali Desai', medicalRecordNumber: 'MRN-008', wardType: 'General', procedureCode: 'PRC-008', procedureName: 'Dialysis', amountMinor: 45000, currency: 'USD', billingDate: DateTime(2024, 2, 10), status: 'Paid', insuranceProvider: 'CarePlus', insuranceCoveragePercent: 100, attendingDoctor: 'Dr. Reddy'),
    PatientBill(id: '9', patientName: 'Rohan Mishra', medicalRecordNumber: 'MRN-009', wardType: 'Private', procedureCode: 'PRC-009', procedureName: ' Hernia Surgery', amountMinor: 180000, currency: 'USD', billingDate: DateTime(2024, 2, 15), status: 'Pending', insuranceProvider: 'HealthFirst', insuranceCoveragePercent: 80, attendingDoctor: 'Dr. Iyer'),
    PatientBill(id: '10', patientName: 'Deepika Shah', medicalRecordNumber: 'MRN-010', wardType: 'General', procedureCode: 'PRC-010', procedureName: 'Tonsillectomy', amountMinor: 75000, currency: 'USD', billingDate: DateTime(2024, 2, 20), status: 'Paid', insuranceProvider: 'MediGuard', insuranceCoveragePercent: 85, attendingDoctor: 'Dr. Kapoor'),
  ];

  @override
  Future<Result<PagedResult<PatientBill>, AppException>> getPatientBills({
    required int page,
    String? search,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    var filtered = _bills;
    if (search != null && search.trim().isNotEmpty) {
      final query = search.trim().toLowerCase();
      filtered = _bills.where((b) =>
        b.patientName.toLowerCase().contains(query) ||
        b.medicalRecordNumber.toLowerCase().contains(query) ||
        b.procedureName.toLowerCase().contains(query)
      ).toList();
    }
    const pageSize = 10;
    final start = (page - 1) * pageSize;
    final end = start + pageSize;
    final safeStart = start.clamp(0, filtered.length);
    final safeEnd = end.clamp(safeStart, filtered.length);
    final items = filtered.sublist(safeStart, safeEnd);
    return Success(PagedResult(
      items: items,
      page: page,
      pageSize: pageSize,
      total: filtered.length,
      hasMore: safeEnd < filtered.length,
    ));
  }

  @override
  Future<Result<PatientBill, AppException>> getPatientBill(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _bills.indexWhere((b) => b.id == id);
    if (index == -1) return const Failure(AppException.notFound());
    return Success(_bills[index]);
  }

  @override
  Future<Result<PatientBill, AppException>> savePatientBill(PatientBill bill) async {
    await Future.delayed(const Duration(milliseconds: 400));
    if (bill.id.isEmpty) {
      final newBill = bill.copyWith(id: '${_bills.length + 1}');
      _bills.insert(0, newBill);
      return Success(newBill);
    }
    final index = _bills.indexWhere((b) => b.id == bill.id);
    if (index == -1) return const Failure(AppException.notFound());
    _bills[index] = bill;
    return Success(bill);
  }
}

@Riverpod(keepAlive: true)
HospitalBillingRepository hospitalBillingRepository(HospitalBillingRepositoryRef ref) {
  if (Env.isMock) return MockHospitalBillingRepository();
  return RealHospitalBillingRepository(ref.read(dioProvider));
}

