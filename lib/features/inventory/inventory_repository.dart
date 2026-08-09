import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../app/env.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'inventory_api.dart';
import 'models/product.dart';
part 'inventory_repository.g.dart';

abstract class InventoryRepository {
  Future<Result<PagedResult<Product>, AppException>> getProducts({required int page, String? search});
  Future<Result<Product, AppException>> getProduct(String id);
  Future<Result<Product, AppException>> saveProduct(Product product);
}

class RealInventoryRepository implements InventoryRepository {
  final InventoryApi _api;
  RealInventoryRepository(Dio dio) : _api = InventoryApi(dio);
  @override Future<Result<PagedResult<Product>, AppException>> getProducts({required int page, String? search}) async { try { final r = await _api.getProducts(page, 20, search: search); return Success(PagedResult(items: r.data, page: r.meta!.page, pageSize: r.meta!.pageSize, total: r.meta!.total, hasMore: r.meta!.hasMore)); } catch (e) { return Failure(toAppException(e)); } }
  @override Future<Result<Product, AppException>> getProduct(String id) async { try { return Success((await _api.getProduct(id)).data); } catch (e) { return Failure(toAppException(e)); } }
  @override Future<Result<Product, AppException>> saveProduct(Product product) async { try { final r = product.id.isEmpty ? await _api.createProduct(product) : await _api.updateProduct(product.id, product); return Success(r.data); } catch (e) { return Failure(toAppException(e)); } }
}

class MockInventoryRepository implements InventoryRepository {
  final List<Product> _items = List.generate(40, (i) => Product(id: '$i', name: 'Product $i', sku: 'SKU-$i', stock: i * 10, priceMinor: 1000 * (i + 1)));
  @override Future<Result<PagedResult<Product>, AppException>> getProducts({required int page, String? search}) async { await Future.delayed(const Duration(milliseconds: 400)); var f = search == null ? _items : _items.where((e) => e.name.toLowerCase().contains(search.toLowerCase())).toList(); final s = (page - 1) * 10; final e = s + 10; final safeStart = s.clamp(0, f.length); final safeEnd = e.clamp(safeStart, f.length); return Success(PagedResult(items: f.sublist(safeStart, safeEnd), page: page, pageSize: 10, total: f.length, hasMore: safeEnd < f.length)); }
  @override Future<Result<Product, AppException>> getProduct(String id) async { await Future.delayed(const Duration(milliseconds: 200)); final index = _items.indexWhere((e) => e.id == id); if (index == -1) return const Failure(AppException.notFound()); return Success(_items[index]); }
  @override Future<Result<Product, AppException>> saveProduct(Product product) async { await Future.delayed(const Duration(milliseconds: 300)); if (product.id.isEmpty) { final n = product.copyWith(id: '${_items.length}'); _items.insert(0, n); return Success(n); } final i = _items.indexWhere((e) => e.id == product.id); if (i == -1) return const Failure(AppException.notFound()); _items[i] = product; return Success(product); }
}

@riverpod InventoryRepository inventoryRepository(InventoryRepositoryRef ref) => Env.isMock ? MockInventoryRepository() : RealInventoryRepository(ref.read(dioProvider));
