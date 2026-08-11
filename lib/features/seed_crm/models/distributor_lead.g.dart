// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'distributor_lead.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DistributorLeadImpl _$$DistributorLeadImplFromJson(
        Map<String, dynamic> json) =>
    _$DistributorLeadImpl(
      id: json['id'] as String,
      businessName: json['businessName'] as String,
      contactPerson: json['contactPerson'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String? ?? '',
      region: json['region'] as String,
      seedCategory: json['seedCategory'] as String,
      estimatedVolumeKg: (json['estimatedVolumeKg'] as num).toInt(),
      status: json['status'] as String,
      notes: json['notes'] as String? ?? '',
    );

Map<String, dynamic> _$$DistributorLeadImplToJson(
        _$DistributorLeadImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'businessName': instance.businessName,
      'contactPerson': instance.contactPerson,
      'phone': instance.phone,
      'email': instance.email,
      'region': instance.region,
      'seedCategory': instance.seedCategory,
      'estimatedVolumeKg': instance.estimatedVolumeKg,
      'status': instance.status,
      'notes': instance.notes,
    };
