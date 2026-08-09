// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pos_vm.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$posCatalogVMHash() => r'd1964d5c838cc51383fae5c347d400dd75fc9248';

/// See also [PosCatalogVM].
@ProviderFor(PosCatalogVM)
final posCatalogVMProvider =
    AutoDisposeAsyncNotifierProvider<PosCatalogVM, List<PosProduct>>.internal(
  PosCatalogVM.new,
  name: r'posCatalogVMProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$posCatalogVMHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PosCatalogVM = AutoDisposeAsyncNotifier<List<PosProduct>>;
String _$posCartVMHash() => r'e709e87d3b6cac686166a8edb3b61115e0ef2307';

/// See also [PosCartVM].
@ProviderFor(PosCartVM)
final posCartVMProvider =
    AutoDisposeNotifierProvider<PosCartVM, List<CartItem>>.internal(
  PosCartVM.new,
  name: r'posCartVMProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$posCartVMHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PosCartVM = AutoDisposeNotifier<List<CartItem>>;
String _$posPaymentMethodVMHash() =>
    r'decc615671b47c5b0e434b4a1ee022af4d18848f';

/// See also [PosPaymentMethodVM].
@ProviderFor(PosPaymentMethodVM)
final posPaymentMethodVMProvider =
    AutoDisposeNotifierProvider<PosPaymentMethodVM, String>.internal(
  PosPaymentMethodVM.new,
  name: r'posPaymentMethodVMProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$posPaymentMethodVMHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PosPaymentMethodVM = AutoDisposeNotifier<String>;
String _$posCheckoutVMHash() => r'640d984d123ddc9622a46e72f03627dca384e9c5';

/// See also [PosCheckoutVM].
@ProviderFor(PosCheckoutVM)
final posCheckoutVMProvider =
    AutoDisposeAsyncNotifierProvider<PosCheckoutVM, PosOrder?>.internal(
  PosCheckoutVM.new,
  name: r'posCheckoutVMProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$posCheckoutVMHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PosCheckoutVM = AutoDisposeAsyncNotifier<PosOrder?>;
String _$posReceiptVMHash() => r'23b4c6712022d39a9d76c7d8d213dc33e6104924';

/// See also [PosReceiptVM].
@ProviderFor(PosReceiptVM)
final posReceiptVMProvider =
    AutoDisposeNotifierProvider<PosReceiptVM, PosOrder?>.internal(
  PosReceiptVM.new,
  name: r'posReceiptVMProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$posReceiptVMHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PosReceiptVM = AutoDisposeNotifier<PosOrder?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
