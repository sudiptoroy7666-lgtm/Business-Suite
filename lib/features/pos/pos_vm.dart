import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/generic_crud/crud_list_vm.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'models/pos_models.dart';
import 'pos_repository.dart';

part 'pos_vm.g.dart';

@riverpod
class PosCatalogVM extends _$PosCatalogVM {
  @override
  Future<List<PosProduct>> build() async {
    final result = await ref.read(posRepositoryProvider).getProducts();

    return result.fold(
      (error) => throw error,
      (products) => products,
    );
  }
}

@riverpod
class PosCartVM extends _$PosCartVM {
  @override
  List<CartItem> build() => const [];

  void add(PosProduct product) {
    if (product.stock <= 0) return;

    final items = [...state];
    final existingIndex =
        items.indexWhere((item) => item.product.id == product.id);

    if (existingIndex == -1) {
      items.add(CartItem(product: product, quantity: 1));
    } else {
      final existing = items[existingIndex];
      if (existing.quantity >= product.stock) return;

      items[existingIndex] = existing.copyWith(
        quantity: existing.quantity + 1,
      );
    }

    state = items;
  }

  void increment(String productId) {
    final items = [...state];
    final index = items.indexWhere((item) => item.product.id == productId);

    if (index == -1) return;

    final item = items[index];
    if (item.quantity >= item.product.stock) return;

    items[index] = item.copyWith(quantity: item.quantity + 1);
    state = items;
  }

  void decrement(String productId) {
    final items = [...state];
    final index = items.indexWhere((item) => item.product.id == productId);

    if (index == -1) return;

    final item = items[index];

    if (item.quantity <= 1) {
      items.removeAt(index);
    } else {
      items[index] = item.copyWith(quantity: item.quantity - 1);
    }

    state = items;
  }

  void remove(String productId) {
    state = state.where((item) => item.product.id != productId).toList();
  }

  void clear() {
    state = const [];
  }
}

@riverpod
class PosPaymentMethodVM extends _$PosPaymentMethodVM {
  @override
  String build() => 'cash';

  void select(String method) {
    state = method;
  }
}

@riverpod
class PosCheckoutVM extends _$PosCheckoutVM {
  @override
  Future<PosOrder?> build() async => null;

  Future<Result<PosOrder, AppException>> checkout(
    List<CartItem> items,
    String paymentMethod,
  ) async {
    if (items.isEmpty) {
      const error = AppException.businessRule(
        'EMPTY_CART',
        'Cart is empty.',
      );

      state = AsyncError(error, StackTrace.current);
      return const Failure(error);
    }

    state = const AsyncLoading();

    final result = await ref.read(posRepositoryProvider).checkout(
          items: items,
          paymentMethod: paymentMethod,
        );

    return result.fold(
      (error) {
        state = AsyncError(error, StackTrace.current);
        return Failure(error);
      },
      (order) {
        state = AsyncData(order);
        ref.read(posCartVMProvider.notifier).clear();
        return Success(order);
      },
    );
  }
}

@riverpod
class PosReceiptVM extends _$PosReceiptVM {
  @override
  PosOrder? build() => null;

  void show(PosOrder order) {
    state = order;
  }

  void clear() {
    state = null;
  }
}

class PosSalesListVM extends CrudListVM<PosOrder> {
  @override
  Future<Result<PagedResult<PosOrder>, AppException>> fetchPage(
    int page, {
    String? search,
  }) {
    return ref.read(posRepositoryProvider).getOrders(
          page: page,
          search: search,
        );
  }
}

final posSalesListProvider =
    AsyncNotifierProvider.autoDispose<CrudListVM<PosOrder>, PagedResult<PosOrder>>(
  PosSalesListVM.new,
);
