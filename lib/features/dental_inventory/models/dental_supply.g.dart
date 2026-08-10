// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dental_supply.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DentalSupplyImpl _$$DentalSupplyImplFromJson(Map<String, dynamic> json) =>
    _$DentalSupplyImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      sku: json['sku'] as String,
      category: json['category'] as String,
      unitType: json['unitType'] as String,
      stockQuantity: (json['stockQuantity'] as num).toInt(),
      reorderLevel: (json['reorderLevel'] as num).toInt(),
      unitPriceMinor: (json['unitPriceMinor'] as num).toInt(),
      currency: json['currency'] as String? ?? 'USD',
      batchNumber: json['batchNumber'] as String,
      expiryDate: DateTime.parse(json['expiryDate'] as String),
      manufacturer: json['manufacturer'] as String,
      storageCondition: json['storageCondition'] as String,
    );

Map<String, dynamic> _$$DentalSupplyImplToJson(_$DentalSupplyImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'sku': instance.sku,
      'category': instance.category,
      'unitType': instance.unitType,
      'stockQuantity': instance.stockQuantity,
      'reorderLevel': instance.reorderLevel,
      'unitPriceMinor': instance.unitPriceMinor,
      'currency': instance.currency,
      'batchNumber': instance.batchNumber,
      'expiryDate': instance.expiryDate.toIso8601String(),
      'manufacturer': instance.manufacturer,
      'storageCondition': instance.storageCondition,
    };
