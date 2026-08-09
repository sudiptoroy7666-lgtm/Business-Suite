import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../app/env.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'hrm_api.dart';
import 'models/employee.dart';
part 'hrm_repository.g.dart';

abstract class HrmRepository {
  Future<Result<PagedResult<Employee>, AppException>> getEmployees({required int page, String? search});
  Future<Result<Employee, AppException>> getEmployee(String id);
  Future<Result<Employee, AppException>> saveEmployee(Employee employee);
}

class RealHrmRepository implements HrmRepository {
  final HrmApi _api;
  RealHrmRepository(Dio dio) : _api = HrmApi(dio);
  @override Future<Result<PagedResult<Employee>, AppException>> getEmployees({required int page, String? search}) async { try { final r = await _api.getEmployees(page, 20, search: search); return Success(PagedResult(items: r.data, page: r.meta!.page, pageSize: r.meta!.pageSize, total: r.meta!.total, hasMore: r.meta!.hasMore)); } catch (e) { return Failure(toAppException(e)); } }
  @override Future<Result<Employee, AppException>> getEmployee(String id) async { try { return Success((await _api.getEmployee(id)).data); } catch (e) { return Failure(toAppException(e)); } }
  @override Future<Result<Employee, AppException>> saveEmployee(Employee employee) async { try { final r = employee.id.isEmpty ? await _api.createEmployee(employee) : await _api.updateEmployee(employee.id, employee); return Success(r.data); } catch (e) { return Failure(toAppException(e)); } }
}

class MockHrmRepository implements HrmRepository {
  final List<Employee> _items = List.generate(30, (i) => Employee(id: '$i', name: 'Employee $i', department: 'Dept ${i%3}', role: i%2==0 ? 'Manager' : 'Staff'));
  @override Future<Result<PagedResult<Employee>, AppException>> getEmployees({required int page, String? search}) async { await Future.delayed(const Duration(milliseconds: 400)); var f = search == null ? _items : _items.where((e) => e.name.toLowerCase().contains(search.toLowerCase())).toList(); final s = (page - 1) * 10; final e = s + 10; final safeStart = s.clamp(0, f.length); final safeEnd = e.clamp(safeStart, f.length); return Success(PagedResult(items: f.sublist(safeStart, safeEnd), page: page, pageSize: 10, total: f.length, hasMore: safeEnd < f.length)); }
  @override Future<Result<Employee, AppException>> getEmployee(String id) async { await Future.delayed(const Duration(milliseconds: 200)); final index = _items.indexWhere((e) => e.id == id); if (index == -1) return const Failure(AppException.notFound()); return Success(_items[index]); }
  @override Future<Result<Employee, AppException>> saveEmployee(Employee employee) async { await Future.delayed(const Duration(milliseconds: 300)); if (employee.id.isEmpty) { final n = employee.copyWith(id: '${_items.length}'); _items.insert(0, n); return Success(n); } final i = _items.indexWhere((e) => e.id == employee.id); if (i == -1) return const Failure(AppException.notFound()); _items[i] = employee; return Success(employee); }
}

@riverpod HrmRepository hrmRepository(HrmRepositoryRef ref) => Env.isMock ? MockHrmRepository() : RealHrmRepository(ref.read(dioProvider));
