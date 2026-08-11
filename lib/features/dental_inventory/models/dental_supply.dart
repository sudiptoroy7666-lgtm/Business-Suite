import 'package:freezed_annotation/freezed_annotation.dart';

part 'dental_supply.freezed.dart';
part 'dental_supply.g.dart';

@freezed
class DentalSupply with _$DentalSupply {
  const factory DentalSupply({
    required String id,
    required String name,
    required String sku,
    required String category,
    required String unitType,
    required int stockQuantity,
    required int reorderLevel,
    required int unitPriceMinor,
    @Default('USD') String currency,
    required String batchNumber,
    required DateTime expiryDate,
    required String manufacturer,
    required String storageCondition,
  }) = _DentalSupply;

  factory DentalSupply.fromJson(Map<String, dynamic> json) =>
      _$DentalSupplyFromJson(json);
}
