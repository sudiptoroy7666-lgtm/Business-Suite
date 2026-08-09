// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pos_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PosProductImpl _$$PosProductImplFromJson(Map<String, dynamic> json) =>
    _$PosProductImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      sku: json['sku'] as String,
      priceMinor: (json['priceMinor'] as num).toInt(),
      stock: (json['stock'] as num).toInt(),
      currency: json['currency'] as String? ?? 'USD',
    );

Map<String, dynamic> _$$PosProductImplToJson(_$PosProductImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'sku': instance.sku,
      'priceMinor': instance.priceMinor,
      'stock': instance.stock,
      'currency': instance.currency,
    };

_$CartItemImpl _$$CartItemImplFromJson(Map<String, dynamic> json) =>
    _$CartItemImpl(
      product: PosProduct.fromJson(json['product'] as Map<String, dynamic>),
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$$CartItemImplToJson(_$CartItemImpl instance) =>
    <String, dynamic>{
      'product': instance.product,
      'quantity': instance.quantity,
    };

_$CheckoutLineImpl _$$CheckoutLineImplFromJson(Map<String, dynamic> json) =>
    _$CheckoutLineImpl(
      productId: json['productId'] as String,
      quantity: (json['quantity'] as num).toInt(),
    );

Map<String, dynamic> _$$CheckoutLineImplToJson(_$CheckoutLineImpl instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'quantity': instance.quantity,
    };

_$CheckoutRequestImpl _$$CheckoutRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$CheckoutRequestImpl(
      lines: (json['lines'] as List<dynamic>)
          .map((e) => CheckoutLine.fromJson(e as Map<String, dynamic>))
          .toList(),
      paymentMethod: json['paymentMethod'] as String,
    );

Map<String, dynamic> _$$CheckoutRequestImplToJson(
        _$CheckoutRequestImpl instance) =>
    <String, dynamic>{
      'lines': instance.lines,
      'paymentMethod': instance.paymentMethod,
    };

_$OrderLineImpl _$$OrderLineImplFromJson(Map<String, dynamic> json) =>
    _$OrderLineImpl(
      productId: json['productId'] as String,
      productName: json['productName'] as String,
      quantity: (json['quantity'] as num).toInt(),
      unitPriceMinor: (json['unitPriceMinor'] as num).toInt(),
      lineTotalMinor: (json['lineTotalMinor'] as num).toInt(),
    );

Map<String, dynamic> _$$OrderLineImplToJson(_$OrderLineImpl instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'productName': instance.productName,
      'quantity': instance.quantity,
      'unitPriceMinor': instance.unitPriceMinor,
      'lineTotalMinor': instance.lineTotalMinor,
    };

_$PosOrderImpl _$$PosOrderImplFromJson(Map<String, dynamic> json) =>
    _$PosOrderImpl(
      id: json['id'] as String,
      createdAtUtc: json['createdAtUtc'] as String,
      status: json['status'] as String,
      paymentMethod: json['paymentMethod'] as String,
      total: Money.fromJson(json['total'] as Map<String, dynamic>),
      lines: (json['lines'] as List<dynamic>)
          .map((e) => OrderLine.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$PosOrderImplToJson(_$PosOrderImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAtUtc': instance.createdAtUtc,
      'status': instance.status,
      'paymentMethod': instance.paymentMethod,
      'total': instance.total,
      'lines': instance.lines,
    };
