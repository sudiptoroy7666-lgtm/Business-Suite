import 'package:freezed_annotation/freezed_annotation.dart';

part 'factory_worker.freezed.dart';
part 'factory_worker.g.dart';

@freezed
class FactoryWorker with _$FactoryWorker {
  const factory FactoryWorker({
    required String id,
    required String fullName,
    required String workerBadgeId,
    required String department,
    required String shiftType,
    required String employmentType,
    required String designation,
    required int dailyRateMinor,
    @Default('USD') String currency,
    required String status,
    required DateTime joinDate,
  }) = _FactoryWorker;

  factory FactoryWorker.fromJson(Map<String, dynamic> json) =>
      _$FactoryWorkerFromJson(json);
}
