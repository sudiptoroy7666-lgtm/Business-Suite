// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ExpenseImpl _$$ExpenseImplFromJson(Map<String, dynamic> json) =>
    _$ExpenseImpl(
      id: json['id'] as String,
      category: json['category'] as String,
      amountMinor: (json['amountMinor'] as num).toInt(),
      date: json['date'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$$ExpenseImplToJson(_$ExpenseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': instance.category,
      'amountMinor': instance.amountMinor,
      'date': instance.date,
      'status': instance.status,
    };
