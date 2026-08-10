import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'diagnostic_admin_api.dart';
import 'models/lab_center.dart';

part 'diagnostic_admin_repository.g.dart';

abstract class DiagnosticAdminRepository {
  Future<Result<PagedResult<LabCenter>, AppException>> getLabCenters({
    required int page,
    String? search,
  });
  Future<Result<LabCenter, AppException>> getLabCenter(String id);
  Future<Result<LabCenter, AppException>> saveLabCenter(LabCenter center);
}

class RealDiagnosticAdminRepository implements DiagnosticAdminRepository {
  final DiagnosticAdminApi _api;
  RealDiagnosticAdminRepository(Dio dio) : _api = DiagnosticAdminApi(dio);

  @override
  Future<Result<PagedResult<LabCenter>, AppException>> getLabCenters({
    required int page,
    String? search,
  }) async {
    try {
      final response = await _api.getLabCenters(page, 20, search: search);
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
  Future<Result<LabCenter, AppException>> getLabCenter(String id) async {
    try {
      final response = await _api.getLabCenter(id);
      return Success(response.data);
    } catch (e) {
      return Failure(toAppException(e));
    }
  }

  @override
  Future<Result<LabCenter, AppException>> saveLabCenter(LabCenter center) async {
    try {
      final response = center.id.isEmpty
          ? await _api.createLabCenter(center)
          : await _api.updateLabCenter(center.id, center);
      return Success(response.data);
    } catch (e) {
      return Failure(toAppException(e));
    }
  }
}

class MockDiagnosticAdminRepository implements DiagnosticAdminRepository {
  final List<LabCenter> _centers = [
    const LabCenter(id: '1', centerName: 'Metro Diagnostics', centerType: 'Multi-Specialty', location: 'Downtown', labDirector: 'Dr. Anil Kapoor', machinesActive: 8, machinesTotal: 10, dailyTestCapacity: 500, currentDailyVolume: 320, operationalStatus: 'Operational', phone: '+1-555-0101', email: 'metro@diag.com'),
    const LabCenter(id: '2', centerName: 'CityScan Lab', centerType: 'Radiology', location: 'Uptown', labDirector: 'Dr. Meena Rao', machinesActive: 5, machinesTotal: 5, dailyTestCapacity: 300, currentDailyVolume: 280, operationalStatus: 'Operational', phone: '+1-555-0102', email: 'cityscan@diag.com'),
    const LabCenter(id: '3', centerName: 'Pathology Plus', centerType: 'Pathology', location: 'Midtown', labDirector: 'Dr. Rajesh Khanna', machinesActive: 3, machinesTotal: 4, dailyTestCapacity: 200, currentDailyVolume: 150, operationalStatus: 'Maintenance', phone: '+1-555-0103', email: 'pathplus@diag.com'),
    const LabCenter(id: '4', centerName: 'QuickTest Diagnostics', centerType: 'General', location: 'Suburbia', labDirector: 'Dr. Sunita Bose', machinesActive: 6, machinesTotal: 8, dailyTestCapacity: 400, currentDailyVolume: 350, operationalStatus: 'Operational', phone: '+1-555-0104', email: 'quicktest@diag.com'),
    const LabCenter(id: '5', centerName: 'CardioScan Center', centerType: 'Cardiology', location: 'Medical District', labDirector: 'Dr. Vikram Malhotra', machinesActive: 4, machinesTotal: 6, dailyTestCapacity: 250, currentDailyVolume: 180, operationalStatus: 'Operational', phone: '+1-555-0105', email: 'cardioscan@diag.com'),
    const LabCenter(id: '6', centerName: 'NeuroLab Imaging', centerType: 'Neurology', location: 'Science Park', labDirector: 'Dr. Kavita Nair', machinesActive: 2, machinesTotal: 3, dailyTestCapacity: 150, currentDailyVolume: 90, operationalStatus: 'Operational', phone: '+1-555-0106', email: 'neurolab@diag.com'),
    const LabCenter(id: '7', centerName: 'OncoPath Labs', centerType: 'Oncology', location: 'Cancer Center', labDirector: 'Dr. Deepak Joshi', machinesActive: 7, machinesTotal: 9, dailyTestCapacity: 350, currentDailyVolume: 310, operationalStatus: 'Operational', phone: '+1-555-0107', email: 'oncopath@diag.com'),
    const LabCenter(id: '8', centerName: 'BabyCheck Diagnostics', centerType: 'Pediatrics', location: 'Family Clinic', labDirector: 'Dr. Rekha Iyer', machinesActive: 4, machinesTotal: 4, dailyTestCapacity: 180, currentDailyVolume: 160, operationalStatus: 'Operational', phone: '+1-555-0108', email: 'babycheck@diag.com'),
    const LabCenter(id: '9', centerName: 'OrthoScan Imaging', centerType: 'Orthopedics', location: 'Sports Complex', labDirector: 'Dr. Ashok Reddy', machinesActive: 3, machinesTotal: 5, dailyTestCapacity: 200, currentDailyVolume: 120, operationalStatus: 'Maintenance', phone: '+1-555-0109', email: 'orthoscan@diag.com'),
    const LabCenter(id: '10', centerName: 'General Health Lab', centerType: 'General', location: 'Central Ave', labDirector: 'Dr. Pooja Sharma', machinesActive: 5, machinesTotal: 7, dailyTestCapacity: 280, currentDailyVolume: 220, operationalStatus: 'Operational', phone: '+1-555-0110', email: 'genhealth@diag.com'),
  ];

  @override
  Future<Result<PagedResult<LabCenter>, AppException>> getLabCenters({
    required int page,
    String? search,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    var filtered = _centers;
    if (search != null && search.trim().isNotEmpty) {
      final query = search.trim().toLowerCase();
      filtered = _centers.where((c) =>
        c.centerName.toLowerCase().contains(query) ||
        c.centerType.toLowerCase().contains(query) ||
        c.location.toLowerCase().contains(query)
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
  Future<Result<LabCenter, AppException>> getLabCenter(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _centers.indexWhere((c) => c.id == id);
    if (index == -1) return const Failure(AppException.notFound());
    return Success(_centers[index]);
  }

  @override
  Future<Result<LabCenter, AppException>> saveLabCenter(LabCenter center) async {
    await Future.delayed(const Duration(milliseconds: 400));
    if (center.id.isEmpty) {
      final newCenter = center.copyWith(id: '${_centers.length + 1}');
      _centers.insert(0, newCenter);
      return Success(newCenter);
    }
    final index = _centers.indexWhere((c) => c.id == center.id);
    if (index == -1) return const Failure(AppException.notFound());
    _centers[index] = center;
    return Success(center);
  }
}

@Riverpod(keepAlive: true)
DiagnosticAdminRepository diagnosticAdminRepository(DiagnosticAdminRepositoryRef ref) {
  if (Env.isMock) return MockDiagnosticAdminRepository();
  return RealDiagnosticAdminRepository(ref.read(dioProvider));
}

