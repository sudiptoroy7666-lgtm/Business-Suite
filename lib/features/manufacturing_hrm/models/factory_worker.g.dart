// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'factory_worker.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FactoryWorkerImpl _$$FactoryWorkerImplFromJson(Map<String, dynamic> json) =>
    _$FactoryWorkerImpl(
      id: json['id'] as String,
      fullName: json['fullName'] as String,
      workerBadgeId: json['workerBadgeId'] as String,
      department: json['department'] as String,
      shiftType: json['shiftType'] as String,
      employmentType: json['employmentType'] as String,
      designation: json['designation'] as String,
      dailyRateMinor: (json['dailyRateMinor'] as num).toInt(),
      currency: json['currency'] as String? ?? 'USD',
      status: json['status'] as String,
      joinDate: DateTime.parse(json['joinDate'] as String),
    );

Map<String, dynamic> _$$FactoryWorkerImplToJson(_$FactoryWorkerImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullName': instance.fullName,
      'workerBadgeId': instance.workerBadgeId,
      'department': instance.department,
      'shiftType': instance.shiftType,
      'employmentType': instance.employmentType,
      'designation': instance.designation,
      'dailyRateMinor': instance.dailyRateMinor,
      'currency': instance.currency,
      'status': instance.status,
      'joinDate': instance.joinDate.toIso8601String(),
    };
