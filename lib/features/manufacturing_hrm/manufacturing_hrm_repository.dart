import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'manufacturing_hrm_api.dart';
import 'models/factory_worker.dart';

part 'manufacturing_hrm_repository.g.dart';

abstract class ManufacturingHrmRepository {
  Future<Result<PagedResult<FactoryWorker>, AppException>> getWorkers({
    required int page,
    String? search,
  });
  Future<Result<FactoryWorker, AppException>> getWorker(String id);
  Future<Result<FactoryWorker, AppException>> saveWorker(FactoryWorker worker);
}

class RealManufacturingHrmRepository implements ManufacturingHrmRepository {
  final ManufacturingHrmApi _api;
  RealManufacturingHrmRepository(Dio dio) : _api = ManufacturingHrmApi(dio);

  @override
  Future<Result<PagedResult<FactoryWorker>, AppException>> getWorkers({
    required int page,
    String? search,
  }) async {
    try {
      final response = await _api.getWorkers(page, 20, search: search);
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
  Future<Result<FactoryWorker, AppException>> getWorker(String id) async {
    try {
      final response = await _api.getWorker(id);
      return Success(response.data);
    } catch (e) {
      return Failure(toAppException(e));
    }
  }

  @override
  Future<Result<FactoryWorker, AppException>> saveWorker(FactoryWorker worker) async {
    try {
      final response = worker.id.isEmpty
          ? await _api.createWorker(worker)
          : await _api.updateWorker(worker.id, worker);
      return Success(response.data);
    } catch (e) {
      return Failure(toAppException(e));
    }
  }
}

class MockManufacturingHrmRepository implements ManufacturingHrmRepository {
  final List<FactoryWorker> _workers = [
    FactoryWorker(id: '1', fullName: 'Ramesh Kumar', workerBadgeId: 'W-001', department: 'Assembly', shiftType: 'Day', employmentType: 'Full-time', designation: 'Line Operator', dailyRateMinor: 2500, currency: 'USD', status: 'Active', joinDate: DateTime(2023, 1, 15)),
    FactoryWorker(id: '2', fullName: 'Suresh Patel', workerBadgeId: 'W-002', department: 'Quality', shiftType: 'Night', employmentType: 'Full-time', designation: 'QC Inspector', dailyRateMinor: 3000, currency: 'USD', status: 'Active', joinDate: DateTime(2023, 2, 20)),
    FactoryWorker(id: '3', fullName: 'Priya Singh', workerBadgeId: 'W-003', department: 'Assembly', shiftType: 'Day', employmentType: 'Contract', designation: 'Line Operator', dailyRateMinor: 2200, currency: 'USD', status: 'On Leave', joinDate: DateTime(2023, 3, 10)),
    FactoryWorker(id: '4', fullName: 'Amit Verma', workerBadgeId: 'W-004', department: 'Maintenance', shiftType: 'Rotational', employmentType: 'Full-time', designation: 'Technician', dailyRateMinor: 3500, currency: 'USD', status: 'Active', joinDate: DateTime(2022, 11, 5)),
    FactoryWorker(id: '5', fullName: 'Sunita Devi', workerBadgeId: 'W-005', department: 'Assembly', shiftType: 'Day', employmentType: 'Full-time', designation: 'Supervisor', dailyRateMinor: 4500, currency: 'USD', status: 'Active', joinDate: DateTime(2022, 6, 1)),
    FactoryWorker(id: '6', fullName: 'Vikram Joshi', workerBadgeId: 'W-006', department: 'Warehouse', shiftType: 'Night', employmentType: 'Contract', designation: 'Material Handler', dailyRateMinor: 2000, currency: 'USD', status: 'Active', joinDate: DateTime(2023, 4, 12)),
    FactoryWorker(id: '7', fullName: 'Kavita Reddy', workerBadgeId: 'W-007', department: 'Quality', shiftType: 'Day', employmentType: 'Full-time', designation: 'Lab Analyst', dailyRateMinor: 3200, currency: 'USD', status: 'Active', joinDate: DateTime(2023, 1, 30)),
    FactoryWorker(id: '8', fullName: 'Deepak Sharma', workerBadgeId: 'W-008', department: 'Maintenance', shiftType: 'Rotational', employmentType: 'Full-time', designation: 'Electrician', dailyRateMinor: 2800, currency: 'USD', status: 'On Leave', joinDate: DateTime(2022, 9, 15)),
    FactoryWorker(id: '9', fullName: 'Pooja Gupta', workerBadgeId: 'W-009', department: 'HR', shiftType: 'Day', employmentType: 'Full-time', designation: 'HR Executive', dailyRateMinor: 3500, currency: 'USD', status: 'Active', joinDate: DateTime(2022, 8, 20)),
    FactoryWorker(id: '10', fullName: 'Rajesh Yadav', workerBadgeId: 'W-010', department: 'Assembly', shiftType: 'Night', employmentType: 'Contract', designation: 'Line Operator', dailyRateMinor: 2300, currency: 'USD', status: 'Active', joinDate: DateTime(2023, 5, 1)),
  ];

  @override
  Future<Result<PagedResult<FactoryWorker>, AppException>> getWorkers({
    required int page,
    String? search,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    var filtered = _workers;
    if (search != null && search.trim().isNotEmpty) {
      final query = search.trim().toLowerCase();
      filtered = _workers.where((w) =>
        w.fullName.toLowerCase().contains(query) ||
        w.workerBadgeId.toLowerCase().contains(query) ||
        w.department.toLowerCase().contains(query)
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
  Future<Result<FactoryWorker, AppException>> getWorker(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _workers.indexWhere((w) => w.id == id);
    if (index == -1) return const Failure(AppException.notFound());
    return Success(_workers[index]);
  }

  @override
  Future<Result<FactoryWorker, AppException>> saveWorker(FactoryWorker worker) async {
    await Future.delayed(const Duration(milliseconds: 400));
    if (worker.id.isEmpty) {
      final newWorker = worker.copyWith(id: '${_workers.length + 1}');
      _workers.insert(0, newWorker);
      return Success(newWorker);
    }
    final index = _workers.indexWhere((w) => w.id == worker.id);
    if (index == -1) return const Failure(AppException.notFound());
    _workers[index] = worker;
    return Success(worker);
  }
}

@Riverpod(keepAlive: true)
ManufacturingHrmRepository manufacturingHrmRepository(ManufacturingHrmRepositoryRef ref) {
  if (Env.isMock) return MockManufacturingHrmRepository();
  return RealManufacturingHrmRepository(ref.read(dioProvider));
}

