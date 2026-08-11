import 'package:freezed_annotation/freezed_annotation.dart';

part 'patient_bill.freezed.dart';
part 'patient_bill.g.dart';

@freezed
class PatientBill with _$PatientBill {
  const factory PatientBill({
    required String id,
    required String patientName,
    required String medicalRecordNumber,
    required String wardType,
    required String procedureCode,
    required String procedureName,
    required int amountMinor,
    @Default('USD') String currency,
    required DateTime billingDate,
    required String status,
    required String insuranceProvider,
    required int insuranceCoveragePercent,
    required String attendingDoctor,
  }) = _PatientBill;

  factory PatientBill.fromJson(Map<String, dynamic> json) =>
      _$PatientBillFromJson(json);
}
