import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'garment_pos_api.dart';
import 'models/garment_models.dart';

import '../../shared/domain/money.dart';

part 'garment_pos_repository.g.dart';

abstract class GarmentPosRepository {
  Future<Result<List<GarmentProduct>, AppException>> getProducts();
  Future<Result<PagedResult<SaleOrder>, AppException>> getSales({
    required int page,
    String? search,
  });
  Future<Result<SaleOrder, AppException>> checkout(CheckoutRequest request);
}

class RealGarmentPosRepository implements GarmentPosRepository {
  final GarmentPosApi _api;
  RealGarmentPosRepository(Dio dio) : _api = GarmentPosApi(dio);

  @override
  Future<Result<List<GarmentProduct>, AppException>> getProducts() async {
    try {
      final response = await _api.getProducts();
      return Success(response.data);
    } catch (e) {
      return Failure(toAppException(e));
    }
  }

  @override
  Future<Result<PagedResult<SaleOrder>, AppException>> getSales({
    required int page,
    String? search,
  }) async {
    try {
      final response = await _api.getSales(page, 20, search: search);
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
  Future<Result<SaleOrder, AppException>> checkout(CheckoutRequest request) async {
    try {
      final response = await _api.checkout(request);
      return Success(response.data);
    } catch (e) {
      return Failure(toAppException(e));
    }
  }
}

class MockGarmentPosRepository implements GarmentPosRepository {
  final List<GarmentProduct> _products = [
    GarmentProduct(id: '1', name: 'Classic Oxford Shirt', sku: 'OX-001', category: 'Shirts', material: 'Cotton', basePriceMinor: 2999, currency: 'USD', variants: [
      GarmentVariant(variantId: 'v1', size: 'M', color: 'Blue', stock: 50, priceMinor: 2999),
      GarmentVariant(variantId: 'v2', size: 'L', color: 'Blue', stock: 30, priceMinor: 2999),
      GarmentVariant(variantId: 'v3', size: 'M', color: 'White', stock: 40, priceMinor: 2999),
    ]),
    GarmentProduct(id: '2', name: 'Slim Fit Chinos', sku: 'CH-002', category: 'Pants', material: 'Stretch Cotton', basePriceMinor: 3499, currency: 'USD', variants: [
      GarmentVariant(variantId: 'v4', size: '30', color: 'Khaki', stock: 25, priceMinor: 3499),
      GarmentVariant(variantId: 'v5', size: '32', color: 'Khaki', stock: 35, priceMinor: 3499),
      GarmentVariant(variantId: 'v6', size: '34', color: 'Navy', stock: 20, priceMinor: 3499),
    ]),
    GarmentProduct(id: '3', name: 'Wool Blend Blazer', sku: 'BZ-003', category: 'Jackets', material: 'Wool Blend', basePriceMinor: 8999, currency: 'USD', variants: [
      GarmentVariant(variantId: 'v7', size: 'M', color: 'Charcoal', stock: 15, priceMinor: 8999),
      GarmentVariant(variantId: 'v8', size: 'L', color: 'Charcoal', stock: 10, priceMinor: 8999),
    ]),
  ];

  final List<SaleOrder> _sales = [];

  @override
  Future<Result<List<GarmentProduct>, AppException>> getProducts() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return Success(_products);
  }

  @override
  Future<Result<PagedResult<SaleOrder>, AppException>> getSales({
    required int page,
    String? search,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    var filtered = _sales;
    if (search != null && search.trim().isNotEmpty) {
      final query = search.trim().toLowerCase();
      filtered = _sales.where((s) => s.id.toLowerCase().contains(query)).toList();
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
  Future<Result<SaleOrder, AppException>> checkout(CheckoutRequest request) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final lines = <OrderLine>[];
    var totalMinor = 0;

    for (final reqLine in request.lines) {
      final productIndex = _products.indexWhere((p) => p.id == reqLine.productId);
      final product = _products[productIndex];
      final variantIndex = product.variants.indexWhere((v) => v.variantId == reqLine.variantId);
      final variant = product.variants[variantIndex];
      
      final lineTotal = variant.priceMinor * reqLine.quantity;
      totalMinor += lineTotal;

      lines.add(OrderLine(
        productId: product.id, productName: product.name, variantId: variant.variantId,
        size: variant.size, color: variant.color, quantity: reqLine.quantity,
        unitPriceMinor: variant.priceMinor, lineTotalMinor: lineTotal,
      ));
      
      final updatedVariant = variant.copyWith(stock: variant.stock - reqLine.quantity);
      final updatedVariants = List<GarmentVariant>.from(product.variants);
      updatedVariants[variantIndex] = updatedVariant;
      final updatedProduct = product.copyWith(variants: updatedVariants);
      _products[productIndex] = updatedProduct;
    }

    final order = SaleOrder(
      id: 'SO-${DateTime.now().millisecondsSinceEpoch}',
      createdAtUtc: DateTime.now().toUtc(),
      status: 'completed', paymentMethod: request.paymentMethod,
      total: Money(amountMinor: totalMinor, currency: 'USD'),
      lines: lines,
    );
    _sales.insert(0, order);
    return Success(order);
  }
}

@Riverpod(keepAlive: true)
GarmentPosRepository garmentPosRepository(GarmentPosRepositoryRef ref) {
  if (Env.isMock) return MockGarmentPosRepository();
  return RealGarmentPosRepository(ref.read(dioProvider));
}
