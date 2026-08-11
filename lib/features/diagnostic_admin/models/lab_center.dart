import 'package:freezed_annotation/freezed_annotation.dart';

part 'lab_center.freezed.dart';
part 'lab_center.g.dart';

@freezed
class LabCenter with _$LabCenter {
  const factory LabCenter({
    required String id,
    required String centerName,
    required String centerType,
    required String location,
    required String labDirector,
    required int machinesActive,
    required int machinesTotal,
    required int dailyTestCapacity,
    required int currentDailyVolume,
    required String operationalStatus,
    required String phone,
    @Default('') String email,
  }) = _LabCenter;

  factory LabCenter.fromJson(Map<String, dynamic> json) =>
      _$LabCenterFromJson(json);
}
