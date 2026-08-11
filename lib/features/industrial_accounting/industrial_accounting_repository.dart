import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'industrial_accounting_api.dart';
import 'models/industrial_expense.dart';

part 'industrial_accounting_repository.g.dart';

abstract class IndustrialAccountingRepository {
  Future<Result<PagedResult<IndustrialExpense>, AppException>> getExpenses({
    required int page,
    String? search,
  });
  Future<Result<IndustrialExpense, AppException>> getExpense(String id);
  Future<Result<IndustrialExpense, AppException>> saveExpense(IndustrialExpense expense);
}

class RealIndustrialAccountingRepository implements IndustrialAccountingRepository {
  final IndustrialAccountingApi _api;
  RealIndustrialAccountingRepository(Dio dio) : _api = IndustrialAccountingApi(dio);

  @override
  Future<Result<PagedResult<IndustrialExpense>, AppException>> getExpenses({
    required int page,
    String? search,
  }) async {
    try {
      final response = await _api.getExpenses(page, 20, search: search);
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
  Future<Result<IndustrialExpense, AppException>> getExpense(String id) async {
    try {
      final response = await _api.getExpense(id);
      return Success(response.data);
    } catch (e) {
      return Failure(toAppException(e));
    }
  }

  @override
  Future<Result<IndustrialExpense, AppException>> saveExpense(IndustrialExpense expense) async {
    try {
      final response = expense.id.isEmpty
          ? await _api.createExpense(expense)
          : await _api.updateExpense(expense.id, expense);
      return Success(response.data);
    } catch (e) {
      return Failure(toAppException(e));
    }
  }
}

class MockIndustrialAccountingRepository implements IndustrialAccountingRepository {
  final List<IndustrialExpense> _expenses = [
    IndustrialExpense(id: '1', description: 'Steel Procurement', category: 'Raw Materials', costCenter: 'CC-001', assetTag: 'AST-001', amountMinor: 500000, currency: 'USD', expenseDate: DateTime(2024, 1, 15), approvalStatus: 'Approved', vendor: 'SteelCorp Ltd', invoiceRef: 'INV-2024-001'),
    IndustrialExpense(id: '2', description: 'Machine Maintenance', category: 'Maintenance', costCenter: 'CC-002', assetTag: 'AST-002', amountMinor: 120000, currency: 'USD', expenseDate: DateTime(2024, 1, 20), approvalStatus: 'Pending', vendor: 'MaintainPro', invoiceRef: 'INV-2024-002'),
    IndustrialExpense(id: '3', description: 'Factory Utilities', category: 'Utilities', costCenter: 'CC-003', assetTag: '', amountMinor: 85000, currency: 'USD', expenseDate: DateTime(2024, 2, 1), approvalStatus: 'Approved', vendor: 'PowerGrid Inc', invoiceRef: 'INV-2024-003'),
    IndustrialExpense(id: '4', description: 'Safety Equipment', category: 'Safety', costCenter: 'CC-004', assetTag: 'AST-004', amountMinor: 45000, currency: 'USD', expenseDate: DateTime(2024, 2, 10), approvalStatus: 'Approved', vendor: 'SafeFirst', invoiceRef: 'INV-2024-004'),
    IndustrialExpense(id: '5', description: 'Logistics - Inbound', category: 'Logistics', costCenter: 'CC-005', assetTag: '', amountMinor: 75000, currency: 'USD', expenseDate: DateTime(2024, 2, 15), approvalStatus: 'Pending', vendor: 'FastTrans', invoiceRef: 'INV-2024-005'),
    IndustrialExpense(id: '6', description: 'CNC Machine Parts', category: 'Spare Parts', costCenter: 'CC-002', assetTag: 'AST-006', amountMinor: 200000, currency: 'USD', expenseDate: DateTime(2024, 3, 1), approvalStatus: 'Approved', vendor: 'PrecisionParts', invoiceRef: 'INV-2024-006'),
    IndustrialExpense(id: '7', description: 'Worker PPE Batch', category: 'Safety', costCenter: 'CC-004', assetTag: '', amountMinor: 30000, currency: 'USD', expenseDate: DateTime(2024, 3, 5), approvalStatus: 'Approved', vendor: 'SafeFirst', invoiceRef: 'INV-2024-007'),
    IndustrialExpense(id: '8', description: 'Annual Insurance', category: 'Insurance', costCenter: 'CC-001', assetTag: '', amountMinor: 300000, currency: 'USD', expenseDate: DateTime(2024, 3, 10), approvalStatus: 'Pending', vendor: 'InsureMax', invoiceRef: 'INV-2024-008'),
    IndustrialExpense(id: '9', description: 'Welding Rods Stock', category: 'Raw Materials', costCenter: 'CC-001', assetTag: '', amountMinor: 60000, currency: 'USD', expenseDate: DateTime(2024, 3, 15), approvalStatus: 'Approved', vendor: 'WeldSupply', invoiceRef: 'INV-2024-009'),
    IndustrialExpense(id: '10', description: 'Generator Service', category: 'Maintenance', costCenter: 'CC-003', assetTag: 'AST-010', amountMinor: 15000, currency: 'USD', expenseDate: DateTime(2024, 3, 20), approvalStatus: 'Approved', vendor: 'PowerCare', invoiceRef: 'INV-2024-010'),
  ];

  @override
  Future<Result<PagedResult<IndustrialExpense>, AppException>> getExpenses({
    required int page,
    String? search,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    var filtered = _expenses;
    if (search != null && search.trim().isNotEmpty) {
      final query = search.trim().toLowerCase();
      filtered = _expenses.where((e) =>
        e.description.toLowerCase().contains(query) ||
        e.category.toLowerCase().contains(query) ||
        e.vendor.toLowerCase().contains(query)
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
  Future<Result<IndustrialExpense, AppException>> getExpense(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _expenses.indexWhere((e) => e.id == id);
    if (index == -1) return const Failure(AppException.notFound());
    return Success(_expenses[index]);
  }

  @override
  Future<Result<IndustrialExpense, AppException>> saveExpense(IndustrialExpense expense) async {
    await Future.delayed(const Duration(milliseconds: 400));
    if (expense.id.isEmpty) {
      final newExpense = expense.copyWith(id: '${_expenses.length + 1}');
      _expenses.insert(0, newExpense);
      return Success(newExpense);
    }
    final index = _expenses.indexWhere((e) => e.id == expense.id);
    if (index == -1) return const Failure(AppException.notFound());
    _expenses[index] = expense;
    return Success(expense);
  }
}

@Riverpod(keepAlive: true)
IndustrialAccountingRepository industrialAccountingRepository(IndustrialAccountingRepositoryRef ref) {
  if (Env.isMock) return MockIndustrialAccountingRepository();
  return RealIndustrialAccountingRepository(ref.read(dioProvider));
}

