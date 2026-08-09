import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/api_response.dart';
import '../../core/network/paged_result.dart';
import 'crm_api.dart';
import 'models/lead.dart';

part 'crm_repository.g.dart';

abstract class CrmRepository {
  Future<Result<PagedResult<Lead>, AppException>> getLeads({required int page, String? search});
  Future<Result<Lead, AppException>> getLead(String id);
  Future<Result<Lead, AppException>> saveLead(Lead lead);
}

class RealCrmRepository implements CrmRepository {
  final CrmApi _api;
  RealCrmRepository(Dio dio) : _api = CrmApi(dio);

  @override
  Future<Result<PagedResult<Lead>, AppException>> getLeads({required int page, String? search}) async {
    try {
      final response = await _api.getLeads(page, 20, search: search);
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
  Future<Result<Lead, AppException>> getLead(String id) async {
    try {
      final response = await _api.getLead(id);
      return Success(response.data);
    } catch (e) {
      return Failure(toAppException(e));
    }
  }

  @override
  Future<Result<Lead, AppException>> saveLead(Lead lead) async {
    try {
      final ApiResponse<Lead> response = lead.id.isEmpty
          ? await _api.createLead(lead)
          : await _api.updateLead(lead.id, lead);
      return Success(response.data);
    } catch (e) {
      return Failure(toAppException(e));
    }
  }
}

class MockCrmRepository implements CrmRepository {
  final List<Lead> _leads = List.generate(24, (i) => Lead(
      id: '$i',
      name: 'Lead Name $i',
      company: 'Corp ${i % 5}',
      stage: i % 3 == 0 ? 'Qualified' : 'New',
      email: 'lead$i@example.com'
  ));

  @override
  Future<Result<PagedResult<Lead>, AppException>> getLeads({required int page, String? search}) async {
    await Future.delayed(const Duration(milliseconds: 600)); // Simulate network
    var filtered = _leads;
    if (search != null && search.isNotEmpty) {
      filtered = _leads.where((l) => l.name.toLowerCase().contains(search.toLowerCase())).toList();
    }

    final pageSize = 10;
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
  Future<Result<Lead, AppException>> getLead(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _leads.indexWhere((l) => l.id == id);

    if (index == -1) {
      return const Failure(AppException.notFound());
    }

    return Success(_leads[index]);
  }

  @override
  Future<Result<Lead, AppException>> saveLead(Lead lead) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (lead.id.isEmpty) {
      final newLead = lead.copyWith(id: '${_leads.length}');
      _leads.insert(0, newLead);
      return Success(newLead);
    } else {
      final index = _leads.indexWhere((l) => l.id == lead.id);
      if (index == -1) return const Failure(AppException.notFound());
      _leads[index] = lead;
      return Success(lead);
    }
  }
}

@riverpod
CrmRepository crmRepository(CrmRepositoryRef ref) {
  if (Env.isMock) return MockCrmRepository();
  return RealCrmRepository(ref.read(dioProvider));
}