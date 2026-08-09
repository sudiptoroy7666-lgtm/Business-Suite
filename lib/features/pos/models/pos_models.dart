import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../shared/domain/money.dart';

part 'pos_models.freezed.dart';
part 'pos_models.g.dart';

@freezed
class PosProduct with _$PosProduct {
  const factory PosProduct({
    required String id,
    required String name,
    required String sku,
    required int priceMinor,
    required int stock,
    @Default('USD') String currency,
  }) = _PosProduct;

  factory PosProduct.fromJson(Map<String, dynamic> json) =>
      _$PosProductFromJson(json);
}

@freezed
class CartItem with _$CartItem {
  const factory CartItem({
    required PosProduct product,
    @Default(1) int quantity,
  }) = _CartItem;

  factory CartItem.fromJson(Map<String, dynamic> json) =>
      _$CartItemFromJson(json);
}

@freezed
class CheckoutLine with _$CheckoutLine {
  const factory CheckoutLine({
    required String productId,
    required int quantity,
  }) = _CheckoutLine;

  factory CheckoutLine.fromJson(Map<String, dynamic> json) =>
      _$CheckoutLineFromJson(json);
}

@freezed
class CheckoutRequest with _$CheckoutRequest {
  const factory CheckoutRequest({
    required List<CheckoutLine> lines,
    required String paymentMethod,
  }) = _CheckoutRequest;

  factory CheckoutRequest.fromJson(Map<String, dynamic> json) =>
      _$CheckoutRequestFromJson(json);
}

@freezed
class OrderLine with _$OrderLine {
  const factory OrderLine({
    required String productId,
    required String productName,
    required int quantity,
    required int unitPriceMinor,
    required int lineTotalMinor,
  }) = _OrderLine;

  factory OrderLine.fromJson(Map<String, dynamic> json) =>
      _$OrderLineFromJson(json);
}

@freezed
class PosOrder with _$PosOrder {
  const factory PosOrder({
    required String id,
    required String createdAtUtc,
    required String status,
    required String paymentMethod,
    required Money total,
    required List<OrderLine> lines,
  }) = _PosOrder;

  factory PosOrder.fromJson(Map<String, dynamic> json) =>
      _$PosOrderFromJson(json);
}
