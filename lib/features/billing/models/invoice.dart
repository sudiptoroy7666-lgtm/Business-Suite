import 'package:freezed_annotation/freezed_annotation.dart';
part 'invoice.freezed.dart';
part 'invoice.g.dart';
@freezed
class Invoice with _$Invoice {
  const factory Invoice({ required String id, required String customerName, required int amountMinor, required String status, required String dueDate }) = _Invoice;
  factory Invoice.fromJson(Map<String, dynamic> json) => _$InvoiceFromJson(json);
}
