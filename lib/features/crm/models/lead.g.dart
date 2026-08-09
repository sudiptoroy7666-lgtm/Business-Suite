// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lead.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LeadImpl _$$LeadImplFromJson(Map<String, dynamic> json) => _$LeadImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      company: json['company'] as String,
      stage: json['stage'] as String,
      email: json['email'] as String? ?? '',
    );

Map<String, dynamic> _$$LeadImplToJson(_$LeadImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'company': instance.company,
      'stage': instance.stage,
      'email': instance.email,
    };
