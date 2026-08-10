// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'garment_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GarmentVariantImpl _$$GarmentVariantImplFromJson(Map<String, dynamic> json) =>
    _$GarmentVariantImpl(
      variantId: json['variantId'] as String,
      size: json['size'] as String,
      color: json['color'] as String,
      stock: (json['stock'] as num).toInt(),
      priceMinor: (json['priceMinor'] as num).toInt(),
    );

Map<String, dynamic> _$$GarmentVariantImplToJson(
        _$GarmentVariantImpl instance) =>
    <String, dynamic>{
      'variantId': instance.variantId,
      'size': instance.size,
      'color': instance.color,
      'stock': instance.stock,
      'priceMinor': instance.priceMinor,
    };

_$GarmentProductImpl _$$GarmentProductImplFromJson(Map<String, dynamic> json) =>
    _$GarmentProductImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      sku: json['sku'] as String,
      category: json['category'] as String,
      material: json['material'] as String,
      basePriceMinor: (json['basePriceMinor'] as num).toInt(),
      currency: json['currency'] as String? ?? 'USD',
      variants: (json['variants'] as List<dynamic>)
          .map((e) => GarmentVariant.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$GarmentProductImplToJson(
        _$GarmentProductImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'sku': instance.sku,
      'category': instance.category,
      'material': instance.material,
      'basePriceMinor': instance.basePriceMinor,
      'currency': instance.currency,
      'variants': instance.variants,
    };

_$CartItemImpl _$$CartItemImplFromJson(Map<String, dynamic> json) =>
    _$CartItemImpl(
      product: GarmentProduct.fromJson(json['product'] as Map<String, dynamic>),
      variant: GarmentVariant.fromJson(json['variant'] as Map<String, dynamic>),
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$$CartItemImplToJson(_$CartItemImpl instance) =>
    <String, dynamic>{
      'product': instance.product,
      'variant': instance.variant,
      'quantity': instance.quantity,
    };

_$OrderLineImpl _$$OrderLineImplFromJson(Map<String, dynamic> json) =>
    _$OrderLineImpl(
      productId: json['productId'] as String,
      productName: json['productName'] as String,
      variantId: json['variantId'] as String,
      size: json['size'] as String,
      color: json['color'] as String,
      quantity: (json['quantity'] as num).toInt(),
      unitPriceMinor: (json['unitPriceMinor'] as num).toInt(),
      lineTotalMinor: (json['lineTotalMinor'] as num).toInt(),
    );

Map<String, dynamic> _$$OrderLineImplToJson(_$OrderLineImpl instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'productName': instance.productName,
      'variantId': instance.variantId,
      'size': instance.size,
      'color': instance.color,
      'quantity': instance.quantity,
      'unitPriceMinor': instance.unitPriceMinor,
      'lineTotalMinor': instance.lineTotalMinor,
    };

_$SaleOrderImpl _$$SaleOrderImplFromJson(Map<String, dynamic> json) =>
    _$SaleOrderImpl(
      id: json['id'] as String,
      createdAtUtc: DateTime.parse(json['createdAtUtc'] as String),
      status: json['status'] as String,
      paymentMethod: json['paymentMethod'] as String,
      total: Money.fromJson(json['total'] as Map<String, dynamic>),
      lines: (json['lines'] as List<dynamic>)
          .map((e) => OrderLine.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$SaleOrderImplToJson(_$SaleOrderImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAtUtc': instance.createdAtUtc.toIso8601String(),
      'status': instance.status,
      'paymentMethod': instance.paymentMethod,
      'total': instance.total,
      'lines': instance.lines,
    };

_$CheckoutLineImpl _$$CheckoutLineImplFromJson(Map<String, dynamic> json) =>
    _$CheckoutLineImpl(
      productId: json['productId'] as String,
      variantId: json['variantId'] as String,
      quantity: (json['quantity'] as num).toInt(),
    );

Map<String, dynamic> _$$CheckoutLineImplToJson(_$CheckoutLineImpl instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'variantId': instance.variantId,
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
