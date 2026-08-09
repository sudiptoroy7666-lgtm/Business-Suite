// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InvoiceImpl _$$InvoiceImplFromJson(Map<String, dynamic> json) =>
    _$InvoiceImpl(
      id: json['id'] as String,
      customerName: json['customerName'] as String,
      amountMinor: (json['amountMinor'] as num).toInt(),
      status: json['status'] as String,
      dueDate: json['dueDate'] as String,
    );

Map<String, dynamic> _$$InvoiceImplToJson(_$InvoiceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'customerName': instance.customerName,
      'amountMinor': instance.amountMinor,
      'status': instance.status,
      'dueDate': instance.dueDate,
    };
