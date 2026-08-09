import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../app/env.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'accounting_api.dart';
import 'models/expense.dart';
part 'accounting_repository.g.dart';

abstract class AccountingRepository {
  Future<Result<PagedResult<Expense>, AppException>> getExpenses({required int page, String? search});
  Future<Result<Expense, AppException>> getExpense(String id);
  Future<Result<Expense, AppException>> saveExpense(Expense expense);
}

class RealAccountingRepository implements AccountingRepository {
  final AccountingApi _api;
  RealAccountingRepository(Dio dio) : _api = AccountingApi(dio);
  @override Future<Result<PagedResult<Expense>, AppException>> getExpenses({required int page, String? search}) async { try { final r = await _api.getExpenses(page, 20, search: search); return Success(PagedResult(items: r.data, page: r.meta!.page, pageSize: r.meta!.pageSize, total: r.meta!.total, hasMore: r.meta!.hasMore)); } catch (e) { return Failure(toAppException(e)); } }
  @override Future<Result<Expense, AppException>> getExpense(String id) async { try { return Success((await _api.getExpense(id)).data); } catch (e) { return Failure(toAppException(e)); } }
  @override Future<Result<Expense, AppException>> saveExpense(Expense expense) async { try { final r = expense.id.isEmpty ? await _api.createExpense(expense) : await _api.updateExpense(expense.id, expense); return Success(r.data); } catch (e) { return Failure(toAppException(e)); } }
}

class MockAccountingRepository implements AccountingRepository {
  final List<Expense> _items = List.generate(20, (i) => Expense(id: '$i', category: i%2==0 ? 'Software' : 'Travel', amountMinor: 2500 * (i+1), date: '2026-08-0${(i%9)+1}', status: 'Approved'));
  @override Future<Result<PagedResult<Expense>, AppException>> getExpenses({required int page, String? search}) async { await Future.delayed(const Duration(milliseconds: 400)); var f = search == null ? _items : _items.where((e) => e.category.toLowerCase().contains(search.toLowerCase())).toList(); final s = (page - 1) * 10; final e = s + 10; final safeStart = s.clamp(0, f.length); final safeEnd = e.clamp(safeStart, f.length); return Success(PagedResult(items: f.sublist(safeStart, safeEnd), page: page, pageSize: 10, total: f.length, hasMore: safeEnd < f.length)); }
  @override Future<Result<Expense, AppException>> getExpense(String id) async { await Future.delayed(const Duration(milliseconds: 200)); final index = _items.indexWhere((e) => e.id == id); if (index == -1) return const Failure(AppException.notFound()); return Success(_items[index]); }
  @override Future<Result<Expense, AppException>> saveExpense(Expense expense) async { await Future.delayed(const Duration(milliseconds: 300)); if (expense.id.isEmpty) { final n = expense.copyWith(id: '${_items.length}'); _items.insert(0, n); return Success(n); } final i = _items.indexWhere((e) => e.id == expense.id); if (i == -1) return const Failure(AppException.notFound()); _items[i] = expense; return Success(expense); }
}

@riverpod AccountingRepository accountingRepository(AccountingRepositoryRef ref) => Env.isMock ? MockAccountingRepository() : RealAccountingRepository(ref.read(dioProvider));
