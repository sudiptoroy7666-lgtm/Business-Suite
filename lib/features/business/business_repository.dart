import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../app/env.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'business_api.dart';
import 'models/branch.dart';
part 'business_repository.g.dart';

abstract class BusinessRepository {
  Future<Result<PagedResult<Branch>, AppException>> getBranches({required int page, String? search});
  Future<Result<Branch, AppException>> getBranch(String id);
  Future<Result<Branch, AppException>> saveBranch(Branch branch);
}

class RealBusinessRepository implements BusinessRepository {
  final BusinessApi _api;
  RealBusinessRepository(Dio dio) : _api = BusinessApi(dio);
  @override Future<Result<PagedResult<Branch>, AppException>> getBranches({required int page, String? search}) async { try { final r = await _api.getBranches(page, 20, search: search); return Success(PagedResult(items: r.data, page: r.meta!.page, pageSize: r.meta!.pageSize, total: r.meta!.total, hasMore: r.meta!.hasMore)); } catch (e) { return Failure(toAppException(e)); } }
  @override Future<Result<Branch, AppException>> getBranch(String id) async { try { return Success((await _api.getBranch(id)).data); } catch (e) { return Failure(toAppException(e)); } }
  @override Future<Result<Branch, AppException>> saveBranch(Branch branch) async { try { final r = branch.id.isEmpty ? await _api.createBranch(branch) : await _api.updateBranch(branch.id, branch); return Success(r.data); } catch (e) { return Failure(toAppException(e)); } }
}

class MockBusinessRepository implements BusinessRepository {
  final List<Branch> _items = List.generate(15, (i) => Branch(id: '$i', name: 'Branch $i', location: 'City ${i%4}', managerName: 'Manager $i'));
  @override Future<Result<PagedResult<Branch>, AppException>> getBranches({required int page, String? search}) async { await Future.delayed(const Duration(milliseconds: 400)); var f = search == null ? _items : _items.where((e) => e.name.toLowerCase().contains(search.toLowerCase())).toList(); final s = (page - 1) * 10; final e = s + 10; final safeStart = s.clamp(0, f.length); final safeEnd = e.clamp(safeStart, f.length); return Success(PagedResult(items: f.sublist(safeStart, safeEnd), page: page, pageSize: 10, total: f.length, hasMore: safeEnd < f.length)); }
  @override Future<Result<Branch, AppException>> getBranch(String id) async { await Future.delayed(const Duration(milliseconds: 200)); final index = _items.indexWhere((e) => e.id == id); if (index == -1) return const Failure(AppException.notFound()); return Success(_items[index]); }
  @override Future<Result<Branch, AppException>> saveBranch(Branch branch) async { await Future.delayed(const Duration(milliseconds: 300)); if (branch.id.isEmpty) { final n = branch.copyWith(id: '${_items.length}'); _items.insert(0, n); return Success(n); } final i = _items.indexWhere((e) => e.id == branch.id); if (i == -1) return const Failure(AppException.notFound()); _items[i] = branch; return Success(branch); }
}

@riverpod BusinessRepository businessRepository(BusinessRepositoryRef ref) => Env.isMock ? MockBusinessRepository() : RealBusinessRepository(ref.read(dioProvider));
