import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../shared/domain/money.dart';

part 'garment_models.freezed.dart';
part 'garment_models.g.dart';

@freezed
class GarmentVariant with _$GarmentVariant {
  const factory GarmentVariant({
    required String variantId,
    required String size,
    required String color,
    required int stock,
    required int priceMinor,
  }) = _GarmentVariant;

  factory GarmentVariant.fromJson(Map<String, dynamic> json) =>
      _$GarmentVariantFromJson(json);
}

@freezed
class GarmentProduct with _$GarmentProduct {
  const factory GarmentProduct({
    required String id,
    required String name,
    required String sku,
    required String category,
    required String material,
    required int basePriceMinor,
    @Default('USD') String currency,
    required List<GarmentVariant> variants,
  }) = _GarmentProduct;

  factory GarmentProduct.fromJson(Map<String, dynamic> json) =>
      _$GarmentProductFromJson(json);
}

@freezed
class CartItem with _$CartItem {
  const factory CartItem({
    required GarmentProduct product,
    required GarmentVariant variant,
    @Default(1) int quantity,
  }) = _CartItem;

  factory CartItem.fromJson(Map<String, dynamic> json) =>
      _$CartItemFromJson(json);
}

@freezed
class OrderLine with _$OrderLine {
  const factory OrderLine({
    required String productId,
    required String productName,
    required String variantId,
    required String size,
    required String color,
    required int quantity,
    required int unitPriceMinor,
    required int lineTotalMinor,
  }) = _OrderLine;

  factory OrderLine.fromJson(Map<String, dynamic> json) =>
      _$OrderLineFromJson(json);
}

@freezed
class SaleOrder with _$SaleOrder {
  const factory SaleOrder({
    required String id,
    required DateTime createdAtUtc,
    required String status,
    required String paymentMethod,
    required Money total,
    required List<OrderLine> lines,
  }) = _SaleOrder;

  factory SaleOrder.fromJson(Map<String, dynamic> json) =>
      _$SaleOrderFromJson(json);
}

@freezed
class CheckoutLine with _$CheckoutLine {
  const factory CheckoutLine({
    required String productId,
    required String variantId,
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