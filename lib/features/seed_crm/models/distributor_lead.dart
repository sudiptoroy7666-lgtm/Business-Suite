import 'package:freezed_annotation/freezed_annotation.dart';

part 'distributor_lead.freezed.dart';
part 'distributor_lead.g.dart';

@freezed
class DistributorLead with _$DistributorLead {
  const factory DistributorLead({
    required String id,
    required String businessName,
    required String contactPerson,
    required String phone,
    @Default('') String email,
    required String region,
    required String seedCategory,
    required int estimatedVolumeKg,
    required String status,
    @Default('') String notes,
  }) = _DistributorLead;

  factory DistributorLead.fromJson(Map<String, dynamic> json) =>
      _$DistributorLeadFromJson(json);
}
