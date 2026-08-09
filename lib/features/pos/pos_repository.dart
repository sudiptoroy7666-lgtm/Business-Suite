import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../app/env.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import '../../shared/domain/money.dart';
import 'models/pos_models.dart';
import 'pos_api.dart';

part 'pos_repository.g.dart';

abstract class PosRepository {
  Future<Result<List<PosProduct>, AppException>> getProducts();

  Future<Result<PagedResult<PosOrder>, AppException>> getOrders({
    required int page,
    String? search,
  });

  Future<Result<PosOrder, AppException>> checkout({
    required List<CartItem> items,
    required String paymentMethod,
  });
}

class RealPosRepository implements PosRepository {
  final PosApi _api;

  RealPosRepository(Dio dio) : _api = PosApi(dio);

  @override
  Future<Result<List<PosProduct>, AppException>> getProducts() async {
    try {
      final response = await _api.getProducts();
      return Success(response.data);
    } catch (error) {
      return Failure(toAppException(error));
    }
  }

  @override
  Future<Result<PagedResult<PosOrder>, AppException>> getOrders({
    required int page,
    String? search,
  }) async {
    try {
      final response = await _api.getOrders(
        page,
        20,
        search: search,
      );

      final meta = response.meta!;

      return Success(
        PagedResult(
          items: response.data,
          page: meta.page,
          pageSize: meta.pageSize,
          total: meta.total,
          hasMore: meta.hasMore,
        ),
      );
    } catch (error) {
      return Failure(toAppException(error));
    }
  }

  @override
  Future<Result<PosOrder, AppException>> checkout({
    required List<CartItem> items,
    required String paymentMethod,
  }) async {
    try {
      final request = CheckoutRequest(
        lines: items
            .map(
              (item) => CheckoutLine(
                productId: item.product.id,
                quantity: item.quantity,
              ),
            )
            .toList(),
        paymentMethod: paymentMethod,
      );

      final response = await _api.checkout(request);
      return Success(response.data);
    } catch (error) {
      return Failure(toAppException(error));
    }
  }
}

class MockPosRepository implements PosRepository {
  static const _uuid = Uuid();

  final List<PosProduct> _products = List.generate(
    12,
    (index) => PosProduct(
      id: 'product_$index',
      name: 'Product $index',
      sku: 'SKU-$index',
      priceMinor: (index + 1) * 1250,
      stock: 8 + index,
      currency: 'USD',
    ),
  );

  final List<PosOrder> _orders = List.generate(
    18,
    (index) {
      final productIndex = index % 12;
      final product = PosProduct(
        id: 'product_$productIndex',
        name: 'Product $productIndex',
        sku: 'SKU-$productIndex',
        priceMinor: (productIndex + 1) * 1250,
        stock: 0,
      );

      final quantity = 1 + (index % 3);
      final lineTotal = product.priceMinor * quantity;

      final lines = [
        OrderLine(
          productId: product.id,
          productName: product.name,
          quantity: quantity,
          unitPriceMinor: product.priceMinor,
          lineTotalMinor: lineTotal,
        ),
      ];

      return PosOrder(
        id: 'order_$index',
        createdAtUtc: DateTime.now()
            .toUtc()
            .subtract(Duration(hours: index * 5))
            .toIso8601String(),
        status: index % 5 == 0 ? 'refunded' : 'completed',
        paymentMethod: index % 3 == 0 ? 'card' : 'cash',
        total: Money(amountMinor: lineTotal, currency: 'USD'),
        lines: lines,
      );
    },
  );

  @override
  Future<Result<List<PosProduct>, AppException>> getProducts() async {
    await Future.delayed(const Duration(milliseconds: 350));
    return Success(List.unmodifiable(_products));
  }

  @override
  Future<Result<PagedResult<PosOrder>, AppException>> getOrders({
    required int page,
    String? search,
  }) async {
    await Future.delayed(const Duration(milliseconds: 450));

    var filtered = _orders;

    if (search != null && search.trim().isNotEmpty) {
      final query = search.trim().toLowerCase();
      filtered = _orders.where((order) {
        return order.id.toLowerCase().contains(query) ||
            order.paymentMethod.toLowerCase().contains(query) ||
            order.status.toLowerCase().contains(query);
      }).toList();
    }

    const pageSize = 10;
    final start = (page - 1) * pageSize;
    final end = start + pageSize;

    final safeStart = start.clamp(0, filtered.length);
    final safeEnd = end.clamp(safeStart, filtered.length);

    final items = filtered.sublist(safeStart, safeEnd);

    return Success(
      PagedResult(
        items: items,
        page: page,
        pageSize: pageSize,
        total: filtered.length,
        hasMore: safeEnd < filtered.length,
      ),
    );
  }

  @override
  Future<Result<PosOrder, AppException>> checkout({
    required List<CartItem> items,
    required String paymentMethod,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));

    if (items.isEmpty) {
      return const Failure(
        AppException.businessRule('EMPTY_CART', 'Cart is empty.'),
      );
    }

    final lines = <OrderLine>[];
    var totalMinor = 0;

    for (final item in items) {
      final productIndex =
          _products.indexWhere((product) => product.id == item.product.id);

      if (productIndex == -1) {
        return Failure(
          AppException.businessRule(
            'PRODUCT_NOT_FOUND',
            '${item.product.name} is no longer available.',
          ),
        );
      }

      final product = _products[productIndex];

      if (item.quantity > product.stock) {
        return Failure(
          AppException.businessRule(
            'INSUFFICIENT_STOCK',
            '${product.name} has insufficient stock.',
          ),
        );
      }

      final lineTotal = product.priceMinor * item.quantity;

      lines.add(
        OrderLine(
          productId: product.id,
          productName: product.name,
          quantity: item.quantity,
          unitPriceMinor: product.priceMinor,
          lineTotalMinor: lineTotal,
        ),
      );

      totalMinor += lineTotal;

      _products[productIndex] = product.copyWith(
        stock: product.stock - item.quantity,
      );
    }

    final order = PosOrder(
      id: _uuid.v4(),
      createdAtUtc: DateTime.now().toUtc().toIso8601String(),
      status: 'completed',
      paymentMethod: paymentMethod,
      total: Money(amountMinor: totalMinor, currency: 'USD'),
      lines: lines,
    );

    _orders.insert(0, order);

    return Success(order);
  }
}

@riverpod
PosRepository posRepository(PosRepositoryRef ref) {
  if (Env.isMock) return MockPosRepository();
  return RealPosRepository(ref.read(dioProvider));
}
