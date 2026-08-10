import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/generic_crud/crud_form_vm.dart';
import '../../core/generic_crud/crud_list_vm.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/network/paged_result.dart';
import 'dental_inventory_repository.dart';
import 'models/dental_supply.dart';

class DentalSuppliesListVM extends CrudListVM<DentalSupply> {
  @override
  Future<Result<PagedResult<DentalSupply>, AppException>> fetchPage(
    int page, {
    String? search,
  }) {
    return ref.read(dentalInventoryRepositoryProvider).getSupplies(
          page: page,
          search: search,
        );
  }
}

final dentalSuppliesListProvider =
    AsyncNotifierProvider.autoDispose<CrudListVM<DentalSupply>, PagedResult<DentalSupply>>(
  DentalSuppliesListVM.new,
);

class DentalSupplyFormVM extends CrudFormVM<DentalSupply> {
  @override
  DentalSupply get emptyItem => DentalSupply(
        id: '',
        name: '',
        sku: '',
        category: 'Restorative',
        unitType: 'Syringe',
        stockQuantity: 0,
        reorderLevel: 0,
        unitPriceMinor: 0,
        batchNumber: '',
        expiryDate: DateTime(1970, 1, 1),
        manufacturer: '',
        storageCondition: 'Room Temp',
      );

  @override
  Future<Result<DentalSupply, AppException>> fetchItem(String id) {
    return ref.read(dentalInventoryRepositoryProvider).getSupply(id);
  }

  @override
  Future<Result<DentalSupply, AppException>> saveItem(DentalSupply item) {
    return ref.read(dentalInventoryRepositoryProvider).saveSupply(item);
  }
}

final dentalSupplyFormProvider =
    AsyncNotifierProvider.autoDispose.family<CrudFormVM<DentalSupply>, DentalSupply?, String>(
  DentalSupplyFormVM.new,
);
