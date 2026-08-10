import 'package:freezed_annotation/freezed_annotation.dart';

part 'industrial_expense.freezed.dart';
part 'industrial_expense.g.dart';

@freezed
class IndustrialExpense with _$IndustrialExpense {
  const factory IndustrialExpense({
    required String id,
    required String description,
    required String category,
    required String costCenter,
    required String assetTag,
    required int amountMinor,
    @Default('USD') String currency,
    required DateTime expenseDate,
    required String approvalStatus,
    required String vendor,
    required String invoiceRef,
  }) = _IndustrialExpense;

  factory IndustrialExpense.fromJson(Map<String, dynamic> json) =>
      _$IndustrialExpenseFromJson(json);
}
