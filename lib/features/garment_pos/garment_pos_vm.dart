import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/generic_crud/crud_list_vm.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'garment_pos_repository.dart';
import 'models/garment_models.dart';

final garmentCatalogProvider = FutureProvider<List<GarmentProduct>>((ref) {
  return ref.read(garmentPosRepositoryProvider).getProducts().then(
    (result) => result.fold(
      (error) => throw error,
      (products) => products,
    ),
  );
});

class GarmentCartNotifier extends Notifier<List<CartItem>> {
  @override
  List<CartItem> build() => [];

  void add(CartItem item) {
    final existingIndex = state.indexWhere((c) => c.variant.variantId == item.variant.variantId);
    if (existingIndex >= 0) {
      final existing = state[existingIndex];
      state = [
        ...state.sublist(0, existingIndex),
        existing.copyWith(quantity: existing.quantity + item.quantity),
        ...state.sublist(existingIndex + 1),
      ];
    } else {
      state = [...state, item];
    }
  }

  void remove(CartItem item) {
    state = state.where((c) => c.variant.variantId != item.variant.variantId).toList();
  }

  void increment(CartItem item) {
    final index = state.indexWhere((c) => c.variant.variantId == item.variant.variantId);
    if (index >= 0) {
      final existing = state[index];
      state = [
        ...state.sublist(0, index),
        existing.copyWith(quantity: existing.quantity + 1),
        ...state.sublist(index + 1),
      ];
    }
  }

  void decrement(CartItem item) {
    final index = state.indexWhere((c) => c.variant.variantId == item.variant.variantId);
    if (index >= 0) {
      final existing = state[index];
      if (existing.quantity <= 1) {
        state = state.where((c) => c.variant.variantId != item.variant.variantId).toList();
      } else {
        state = [
          ...state.sublist(0, index),
          existing.copyWith(quantity: existing.quantity - 1),
          ...state.sublist(index + 1),
        ];
      }
    }
  }

  void clear() {
    state = [];
  }
}

final garmentCartProvider = NotifierProvider<GarmentCartNotifier, List<CartItem>>(GarmentCartNotifier.new);

class GarmentCheckoutNotifier extends AsyncNotifier<SaleOrder> {
  @override
  Future<SaleOrder> build() async {
    throw UnsupportedError('Call checkout instead of build');
  }

  Future<SaleOrder> checkout(String paymentMethod) async {
    final cart = ref.read(garmentCartProvider);
    if (cart.isEmpty) {
      throw AppException.businessRule('empty_cart', 'Cart is empty');
    }

    final request = CheckoutRequest(
      lines: cart.map((item) => CheckoutLine(
        productId: item.product.id,
        variantId: item.variant.variantId,
        quantity: item.quantity,
      )).toList(),
      paymentMethod: paymentMethod,
    );

    final result = await ref.read(garmentPosRepositoryProvider).checkout(request);
    return result.fold(
      (error) => throw error,
      (order) {
        ref.read(garmentCartProvider.notifier).clear();
        return order;
      },
    );
  }
}

final garmentCheckoutProvider = AsyncNotifierProvider<GarmentCheckoutNotifier, SaleOrder>(GarmentCheckoutNotifier.new);

class GarmentSalesListVM extends CrudListVM<SaleOrder> {
  @override
  Future<Result<PagedResult<SaleOrder>, AppException>> fetchPage(
    int page, {
    String? search,
  }) {
    return ref.read(garmentPosRepositoryProvider).getSales(
          page: page,
          search: search,
        );
  }
}

final garmentSalesListProvider =
    AsyncNotifierProvider.autoDispose<CrudListVM<SaleOrder>, PagedResult<SaleOrder>>(
  GarmentSalesListVM.new,
);
