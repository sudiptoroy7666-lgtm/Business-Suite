import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../app/env.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'billing_api.dart';
import 'models/invoice.dart';
part 'billing_repository.g.dart';

abstract class BillingRepository {
  Future<Result<PagedResult<Invoice>, AppException>> getInvoices({required int page, String? search});
  Future<Result<Invoice, AppException>> getInvoice(String id);
  Future<Result<Invoice, AppException>> saveInvoice(Invoice invoice);
}

class RealBillingRepository implements BillingRepository {
  final BillingApi _api;
  RealBillingRepository(Dio dio) : _api = BillingApi(dio);
  @override Future<Result<PagedResult<Invoice>, AppException>> getInvoices({required int page, String? search}) async { try { final r = await _api.getInvoices(page, 20, search: search); return Success(PagedResult(items: r.data, page: r.meta!.page, pageSize: r.meta!.pageSize, total: r.meta!.total, hasMore: r.meta!.hasMore)); } catch (e) { return Failure(toAppException(e)); } }
  @override Future<Result<Invoice, AppException>> getInvoice(String id) async { try { return Success((await _api.getInvoice(id)).data); } catch (e) { return Failure(toAppException(e)); } }
  @override Future<Result<Invoice, AppException>> saveInvoice(Invoice invoice) async { try { final r = invoice.id.isEmpty ? await _api.createInvoice(invoice) : await _api.updateInvoice(invoice.id, invoice); return Success(r.data); } catch (e) { return Failure(toAppException(e)); } }
}

class MockBillingRepository implements BillingRepository {
  final List<Invoice> _items = List.generate(25, (i) => Invoice(id: '$i', customerName: 'Customer $i', amountMinor: 50000 * (i+1), status: i%3==0 ? 'Paid' : 'Pending', dueDate: '2026-12-0${(i%9)+1}'));
  @override Future<Result<PagedResult<Invoice>, AppException>> getInvoices({required int page, String? search}) async { await Future.delayed(const Duration(milliseconds: 400)); var f = search == null ? _items : _items.where((e) => e.customerName.toLowerCase().contains(search.toLowerCase())).toList(); final s = (page - 1) * 10; final e = s + 10; final safeStart = s.clamp(0, f.length); final safeEnd = e.clamp(safeStart, f.length); return Success(PagedResult(items: f.sublist(safeStart, safeEnd), page: page, pageSize: 10, total: f.length, hasMore: safeEnd < f.length)); }
  @override Future<Result<Invoice, AppException>> getInvoice(String id) async { await Future.delayed(const Duration(milliseconds: 200)); final index = _items.indexWhere((e) => e.id == id); if (index == -1) return const Failure(AppException.notFound()); return Success(_items[index]); }
  @override Future<Result<Invoice, AppException>> saveInvoice(Invoice invoice) async { await Future.delayed(const Duration(milliseconds: 300)); if (invoice.id.isEmpty) { final n = invoice.copyWith(id: '${_items.length}'); _items.insert(0, n); return Success(n); } final i = _items.indexWhere((e) => e.id == invoice.id); if (i == -1) return const Failure(AppException.notFound()); _items[i] = invoice; return Success(invoice); }
}

@riverpod BillingRepository billingRepository(BillingRepositoryRef ref) => Env.isMock ? MockBillingRepository() : RealBillingRepository(ref.read(dioProvider));
