import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/generic_crud/crud_form_vm.dart';
import '../../core/generic_crud/crud_list_vm.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'inventory_repository.dart';
import 'models/product.dart';

class ProductsListVM extends CrudListVM<Product> {
  @override
  Future<Result<PagedResult<Product>, AppException>> fetchPage(
    int page, {
    String? search,
  }) {
    return ref.read(inventoryRepositoryProvider).getProducts(
          page: page,
          search: search,
        );
  }
}

final productsListProvider =
    AsyncNotifierProvider.autoDispose<CrudListVM<Product>, PagedResult<Product>>(
  ProductsListVM.new,
);

class ProductFormVM extends CrudFormVM<Product> {
  @override
  Product get emptyItem => const Product(
        id: '',
        name: '',
        sku: '',
        stock: 0,
        priceMinor: 0,
      );

  @override
  Future<Result<Product, AppException>> fetchItem(String id) {
    return ref.read(inventoryRepositoryProvider).getProduct(id);
  }

  @override
  Future<Result<Product, AppException>> saveItem(Product item) {
    return ref.read(inventoryRepositoryProvider).saveProduct(item);
  }
}

final productFormProvider =
    AsyncNotifierProvider.autoDispose.family<CrudFormVM<Product>, Product?, String>(
  ProductFormVM.new,
);
