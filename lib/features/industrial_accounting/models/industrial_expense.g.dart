// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'industrial_expense.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IndustrialExpenseImpl _$$IndustrialExpenseImplFromJson(
        Map<String, dynamic> json) =>
    _$IndustrialExpenseImpl(
      id: json['id'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      costCenter: json['costCenter'] as String,
      assetTag: json['assetTag'] as String,
      amountMinor: (json['amountMinor'] as num).toInt(),
      currency: json['currency'] as String? ?? 'USD',
      expenseDate: DateTime.parse(json['expenseDate'] as String),
      approvalStatus: json['approvalStatus'] as String,
      vendor: json['vendor'] as String,
      invoiceRef: json['invoiceRef'] as String,
    );

Map<String, dynamic> _$$IndustrialExpenseImplToJson(
        _$IndustrialExpenseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'description': instance.description,
      'category': instance.category,
      'costCenter': instance.costCenter,
      'assetTag': instance.assetTag,
      'amountMinor': instance.amountMinor,
      'currency': instance.currency,
      'expenseDate': instance.expenseDate.toIso8601String(),
      'approvalStatus': instance.approvalStatus,
      'vendor': instance.vendor,
      'invoiceRef': instance.invoiceRef,
    };
