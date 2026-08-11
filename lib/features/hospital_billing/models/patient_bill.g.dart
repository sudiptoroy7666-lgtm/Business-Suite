// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patient_bill.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PatientBillImpl _$$PatientBillImplFromJson(Map<String, dynamic> json) =>
    _$PatientBillImpl(
      id: json['id'] as String,
      patientName: json['patientName'] as String,
      medicalRecordNumber: json['medicalRecordNumber'] as String,
      wardType: json['wardType'] as String,
      procedureCode: json['procedureCode'] as String,
      procedureName: json['procedureName'] as String,
      amountMinor: (json['amountMinor'] as num).toInt(),
      currency: json['currency'] as String? ?? 'USD',
      billingDate: DateTime.parse(json['billingDate'] as String),
      status: json['status'] as String,
      insuranceProvider: json['insuranceProvider'] as String,
      insuranceCoveragePercent:
          (json['insuranceCoveragePercent'] as num).toInt(),
      attendingDoctor: json['attendingDoctor'] as String,
    );

Map<String, dynamic> _$$PatientBillImplToJson(_$PatientBillImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'patientName': instance.patientName,
      'medicalRecordNumber': instance.medicalRecordNumber,
      'wardType': instance.wardType,
      'procedureCode': instance.procedureCode,
      'procedureName': instance.procedureName,
      'amountMinor': instance.amountMinor,
      'currency': instance.currency,
      'billingDate': instance.billingDate.toIso8601String(),
      'status': instance.status,
      'insuranceProvider': instance.insuranceProvider,
      'insuranceCoveragePercent': instance.insuranceCoveragePercent,
      'attendingDoctor': instance.attendingDoctor,
    };
