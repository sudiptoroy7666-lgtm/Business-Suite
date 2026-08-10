// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lab_center.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LabCenterImpl _$$LabCenterImplFromJson(Map<String, dynamic> json) =>
    _$LabCenterImpl(
      id: json['id'] as String,
      centerName: json['centerName'] as String,
      centerType: json['centerType'] as String,
      location: json['location'] as String,
      labDirector: json['labDirector'] as String,
      machinesActive: (json['machinesActive'] as num).toInt(),
      machinesTotal: (json['machinesTotal'] as num).toInt(),
      dailyTestCapacity: (json['dailyTestCapacity'] as num).toInt(),
      currentDailyVolume: (json['currentDailyVolume'] as num).toInt(),
      operationalStatus: json['operationalStatus'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String? ?? '',
    );

Map<String, dynamic> _$$LabCenterImplToJson(_$LabCenterImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'centerName': instance.centerName,
      'centerType': instance.centerType,
      'location': instance.location,
      'labDirector': instance.labDirector,
      'machinesActive': instance.machinesActive,
      'machinesTotal': instance.machinesTotal,
      'dailyTestCapacity': instance.dailyTestCapacity,
      'currentDailyVolume': instance.currentDailyVolume,
      'operationalStatus': instance.operationalStatus,
      'phone': instance.phone,
      'email': instance.email,
    };
