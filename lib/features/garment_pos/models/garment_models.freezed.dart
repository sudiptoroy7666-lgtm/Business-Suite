// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'garment_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GarmentVariant _$GarmentVariantFromJson(Map<String, dynamic> json) {
  return _GarmentVariant.fromJson(json);
}

/// @nodoc
mixin _$GarmentVariant {
  String get variantId => throw _privateConstructorUsedError;
  String get size => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  int get stock => throw _privateConstructorUsedError;
  int get priceMinor => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GarmentVariantCopyWith<GarmentVariant> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GarmentVariantCopyWith<$Res> {
  factory $GarmentVariantCopyWith(
          GarmentVariant value, $Res Function(GarmentVariant) then) =
      _$GarmentVariantCopyWithImpl<$Res, GarmentVariant>;
  @useResult
  $Res call(
      {String variantId, String size, String color, int stock, int priceMinor});
}

/// @nodoc
class _$GarmentVariantCopyWithImpl<$Res, $Val extends GarmentVariant>
    implements $GarmentVariantCopyWith<$Res> {
  _$GarmentVariantCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? variantId = null,
    Object? size = null,
    Object? color = null,
    Object? stock = null,
    Object? priceMinor = null,
  }) {
    return _then(_value.copyWith(
      variantId: null == variantId
          ? _value.variantId
          : variantId // ignore: cast_nullable_to_non_nullable
              as String,
      size: null == size
          ? _value.size
          : size // ignore: cast_nullable_to_non_nullable
              as String,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      stock: null == stock
          ? _value.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as int,
      priceMinor: null == priceMinor
          ? _value.priceMinor
          : priceMinor // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GarmentVariantImplCopyWith<$Res>
    implements $GarmentVariantCopyWith<$Res> {
  factory _$$GarmentVariantImplCopyWith(_$GarmentVariantImpl value,
          $Res Function(_$GarmentVariantImpl) then) =
      __$$GarmentVariantImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String variantId, String size, String color, int stock, int priceMinor});
}

/// @nodoc
class __$$GarmentVariantImplCopyWithImpl<$Res>
    extends _$GarmentVariantCopyWithImpl<$Res, _$GarmentVariantImpl>
    implements _$$GarmentVariantImplCopyWith<$Res> {
  __$$GarmentVariantImplCopyWithImpl(
      _$GarmentVariantImpl _value, $Res Function(_$GarmentVariantImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? variantId = null,
    Object? size = null,
    Object? color = null,
    Object? stock = null,
    Object? priceMinor = null,
  }) {
    return _then(_$GarmentVariantImpl(
      variantId: null == variantId
          ? _value.variantId
          : variantId // ignore: cast_nullable_to_non_nullable
              as String,
      size: null == size
          ? _value.size
          : size // ignore: cast_nullable_to_non_nullable
              as String,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      stock: null == stock
          ? _value.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as int,
      priceMinor: null == priceMinor
          ? _value.priceMinor
          : priceMinor // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GarmentVariantImpl implements _GarmentVariant {
  const _$GarmentVariantImpl(
      {required this.variantId,
      required this.size,
      required this.color,
      required this.stock,
      required this.priceMinor});

  factory _$GarmentVariantImpl.fromJson(Map<String, dynamic> json) =>
      _$$GarmentVariantImplFromJson(json);

  @override
  final String variantId;
  @override
  final String size;
  @override
  final String color;
  @override
  final int stock;
  @override
  final int priceMinor;

  @override
  String toString() {
    return 'GarmentVariant(variantId: $variantId, size: $size, color: $color, stock: $stock, priceMinor: $priceMinor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GarmentVariantImpl &&
            (identical(other.variantId, variantId) ||
                other.variantId == variantId) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.stock, stock) || other.stock == stock) &&
            (identical(other.priceMinor, priceMinor) ||
                other.priceMinor == priceMinor));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, variantId, size, color, stock, priceMinor);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GarmentVariantImplCopyWith<_$GarmentVariantImpl> get copyWith =>
      __$$GarmentVariantImplCopyWithImpl<_$GarmentVariantImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GarmentVariantImplToJson(
      this,
    );
  }
}

abstract class _GarmentVariant implements GarmentVariant {
  const factory _GarmentVariant(
      {required final String variantId,
      required final String size,
      required final String color,
      required final int stock,
      required final int priceMinor}) = _$GarmentVariantImpl;

  factory _GarmentVariant.fromJson(Map<String, dynamic> json) =
      _$GarmentVariantImpl.fromJson;

  @override
  String get variantId;
  @override
  String get size;
  @override
  String get color;
  @override
  int get stock;
  @override
  int get priceMinor;
  @override
  @JsonKey(ignore: true)
  _$$GarmentVariantImplCopyWith<_$GarmentVariantImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GarmentProduct _$GarmentProductFromJson(Map<String, dynamic> json) {
  return _GarmentProduct.fromJson(json);
}

/// @nodoc
mixin _$GarmentProduct {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get sku => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  String get material => throw _privateConstructorUsedError;
  int get basePriceMinor => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  List<GarmentVariant> get variants => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GarmentProductCopyWith<GarmentProduct> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GarmentProductCopyWith<$Res> {
  factory $GarmentProductCopyWith(
          GarmentProduct value, $Res Function(GarmentProduct) then) =
      _$GarmentProductCopyWithImpl<$Res, GarmentProduct>;
  @useResult
  $Res call(
      {String id,
      String name,
      String sku,
      String category,
      String material,
      int basePriceMinor,
      String currency,
      List<GarmentVariant> variants});
}

/// @nodoc
class _$GarmentProductCopyWithImpl<$Res, $Val extends GarmentProduct>
    implements $GarmentProductCopyWith<$Res> {
  _$GarmentProductCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? sku = null,
    Object? category = null,
    Object? material = null,
    Object? basePriceMinor = null,
    Object? currency = null,
    Object? variants = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      material: null == material
          ? _value.material
          : material // ignore: cast_nullable_to_non_nullable
              as String,
      basePriceMinor: null == basePriceMinor
          ? _value.basePriceMinor
          : basePriceMinor // ignore: cast_nullable_to_non_nullable
              as int,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      variants: null == variants
          ? _value.variants
          : variants // ignore: cast_nullable_to_non_nullable
              as List<GarmentVariant>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GarmentProductImplCopyWith<$Res>
    implements $GarmentProductCopyWith<$Res> {
  factory _$$GarmentProductImplCopyWith(_$GarmentProductImpl value,
          $Res Function(_$GarmentProductImpl) then) =
      __$$GarmentProductImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String sku,
      String category,
      String material,
      int basePriceMinor,
      String currency,
      List<GarmentVariant> variants});
}

/// @nodoc
class __$$GarmentProductImplCopyWithImpl<$Res>
    extends _$GarmentProductCopyWithImpl<$Res, _$GarmentProductImpl>
    implements _$$GarmentProductImplCopyWith<$Res> {
  __$$GarmentProductImplCopyWithImpl(
      _$GarmentProductImpl _value, $Res Function(_$GarmentProductImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? sku = null,
    Object? category = null,
    Object? material = null,
    Object? basePriceMinor = null,
    Object? currency = null,
    Object? variants = null,
  }) {
    return _then(_$GarmentProductImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      material: null == material
          ? _value.material
          : material // ignore: cast_nullable_to_non_nullable
              as String,
      basePriceMinor: null == basePriceMinor
          ? _value.basePriceMinor
          : basePriceMinor // ignore: cast_nullable_to_non_nullable
              as int,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      variants: null == variants
          ? _value._variants
          : variants // ignore: cast_nullable_to_non_nullable
              as List<GarmentVariant>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GarmentProductImpl implements _GarmentProduct {
  const _$GarmentProductImpl(
      {required this.id,
      required this.name,
      required this.sku,
      required this.category,
      required this.material,
      required this.basePriceMinor,
      this.currency = 'USD',
      required final List<GarmentVariant> variants})
      : _variants = variants;

  factory _$GarmentProductImpl.fromJson(Map<String, dynamic> json) =>
      _$$GarmentProductImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String sku;
  @override
  final String category;
  @override
  final String material;
  @override
  final int basePriceMinor;
  @override
  @JsonKey()
  final String currency;
  final List<GarmentVariant> _variants;
  @override
  List<GarmentVariant> get variants {
    if (_variants is EqualUnmodifiableListView) return _variants;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_variants);
  }

  @override
  String toString() {
    return 'GarmentProduct(id: $id, name: $name, sku: $sku, category: $category, material: $material, basePriceMinor: $basePriceMinor, currency: $currency, variants: $variants)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GarmentProductImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.sku, sku) || other.sku == sku) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.material, material) ||
                other.material == material) &&
            (identical(other.basePriceMinor, basePriceMinor) ||
                other.basePriceMinor == basePriceMinor) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            const DeepCollectionEquality().equals(other._variants, _variants));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      sku,
      category,
      material,
      basePriceMinor,
      currency,
      const DeepCollectionEquality().hash(_variants));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GarmentProductImplCopyWith<_$GarmentProductImpl> get copyWith =>
      __$$GarmentProductImplCopyWithImpl<_$GarmentProductImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GarmentProductImplToJson(
      this,
    );
  }
}

abstract class _GarmentProduct implements GarmentProduct {
  const factory _GarmentProduct(
      {required final String id,
      required final String name,
      required final String sku,
      required final String category,
      required final String material,
      required final int basePriceMinor,
      final String currency,
      required final List<GarmentVariant> variants}) = _$GarmentProductImpl;

  factory _GarmentProduct.fromJson(Map<String, dynamic> json) =
      _$GarmentProductImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get sku;
  @override
  String get category;
  @override
  String get material;
  @override
  int get basePriceMinor;
  @override
  String get currency;
  @override
  List<GarmentVariant> get variants;
  @override
  @JsonKey(ignore: true)
  _$$GarmentProductImplCopyWith<_$GarmentProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CartItem _$CartItemFromJson(Map<String, dynamic> json) {
  return _CartItem.fromJson(json);
}

/// @nodoc
mixin _$CartItem {
  GarmentProduct get product => throw _privateConstructorUsedError;
  GarmentVariant get variant => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CartItemCopyWith<CartItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CartItemCopyWith<$Res> {
  factory $CartItemCopyWith(CartItem value, $Res Function(CartItem) then) =
      _$CartItemCopyWithImpl<$Res, CartItem>;
  @useResult
  $Res call({GarmentProduct product, GarmentVariant variant, int quantity});

  $GarmentProductCopyWith<$Res> get product;
  $GarmentVariantCopyWith<$Res> get variant;
}

/// @nodoc
class _$CartItemCopyWithImpl<$Res, $Val extends CartItem>
    implements $CartItemCopyWith<$Res> {
  _$CartItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? product = null,
    Object? variant = null,
    Object? quantity = null,
  }) {
    return _then(_value.copyWith(
      product: null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as GarmentProduct,
      variant: null == variant
          ? _value.variant
          : variant // ignore: cast_nullable_to_non_nullable
              as GarmentVariant,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $GarmentProductCopyWith<$Res> get product {
    return $GarmentProductCopyWith<$Res>(_value.product, (value) {
      return _then(_value.copyWith(product: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $GarmentVariantCopyWith<$Res> get variant {
    return $GarmentVariantCopyWith<$Res>(_value.variant, (value) {
      return _then(_value.copyWith(variant: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CartItemImplCopyWith<$Res>
    implements $CartItemCopyWith<$Res> {
  factory _$$CartItemImplCopyWith(
          _$CartItemImpl value, $Res Function(_$CartItemImpl) then) =
      __$$CartItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({GarmentProduct product, GarmentVariant variant, int quantity});

  @override
  $GarmentProductCopyWith<$Res> get product;
  @override
  $GarmentVariantCopyWith<$Res> get variant;
}

/// @nodoc
class __$$CartItemImplCopyWithImpl<$Res>
    extends _$CartItemCopyWithImpl<$Res, _$CartItemImpl>
    implements _$$CartItemImplCopyWith<$Res> {
  __$$CartItemImplCopyWithImpl(
      _$CartItemImpl _value, $Res Function(_$CartItemImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? product = null,
    Object? variant = null,
    Object? quantity = null,
  }) {
    return _then(_$CartItemImpl(
      product: null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as GarmentProduct,
      variant: null == variant
          ? _value.variant
          : variant // ignore: cast_nullable_to_non_nullable
              as GarmentVariant,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CartItemImpl implements _CartItem {
  const _$CartItemImpl(
      {required this.product, required this.variant, this.quantity = 1});

  factory _$CartItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$CartItemImplFromJson(json);

  @override
  final GarmentProduct product;
  @override
  final GarmentVariant variant;
  @override
  @JsonKey()
  final int quantity;

  @override
  String toString() {
    return 'CartItem(product: $product, variant: $variant, quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CartItemImpl &&
            (identical(other.product, product) || other.product == product) &&
            (identical(other.variant, variant) || other.variant == variant) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, product, variant, quantity);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CartItemImplCopyWith<_$CartItemImpl> get copyWith =>
      __$$CartItemImplCopyWithImpl<_$CartItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CartItemImplToJson(
      this,
    );
  }
}

abstract class _CartItem implements CartItem {
  const factory _CartItem(
      {required final GarmentProduct product,
      required final GarmentVariant variant,
      final int quantity}) = _$CartItemImpl;

  factory _CartItem.fromJson(Map<String, dynamic> json) =
      _$CartItemImpl.fromJson;

  @override
  GarmentProduct get product;
  @override
  GarmentVariant get variant;
  @override
  int get quantity;
  @override
  @JsonKey(ignore: true)
  _$$CartItemImplCopyWith<_$CartItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OrderLine _$OrderLineFromJson(Map<String, dynamic> json) {
  return _OrderLine.fromJson(json);
}

/// @nodoc
mixin _$OrderLine {
  String get productId => throw _privateConstructorUsedError;
  String get productName => throw _privateConstructorUsedError;
  String get variantId => throw _privateConstructorUsedError;
  String get size => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  int get unitPriceMinor => throw _privateConstructorUsedError;
  int get lineTotalMinor => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OrderLineCopyWith<OrderLine> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderLineCopyWith<$Res> {
  factory $OrderLineCopyWith(OrderLine value, $Res Function(OrderLine) then) =
      _$OrderLineCopyWithImpl<$Res, OrderLine>;
  @useResult
  $Res call(
      {String productId,
      String productName,
      String variantId,
      String size,
      String color,
      int quantity,
      int unitPriceMinor,
      int lineTotalMinor});
}

/// @nodoc
class _$OrderLineCopyWithImpl<$Res, $Val extends OrderLine>
    implements $OrderLineCopyWith<$Res> {
  _$OrderLineCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
    Object? productName = null,
    Object? variantId = null,
    Object? size = null,
    Object? color = null,
    Object? quantity = null,
    Object? unitPriceMinor = null,
    Object? lineTotalMinor = null,
  }) {
    return _then(_value.copyWith(
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      productName: null == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      variantId: null == variantId
          ? _value.variantId
          : variantId // ignore: cast_nullable_to_non_nullable
              as String,
      size: null == size
          ? _value.size
          : size // ignore: cast_nullable_to_non_nullable
              as String,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      unitPriceMinor: null == unitPriceMinor
          ? _value.unitPriceMinor
          : unitPriceMinor // ignore: cast_nullable_to_non_nullable
              as int,
      lineTotalMinor: null == lineTotalMinor
          ? _value.lineTotalMinor
          : lineTotalMinor // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OrderLineImplCopyWith<$Res>
    implements $OrderLineCopyWith<$Res> {
  factory _$$OrderLineImplCopyWith(
          _$OrderLineImpl value, $Res Function(_$OrderLineImpl) then) =
      __$$OrderLineImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String productId,
      String productName,
      String variantId,
      String size,
      String color,
      int quantity,
      int unitPriceMinor,
      int lineTotalMinor});
}

/// @nodoc
class __$$OrderLineImplCopyWithImpl<$Res>
    extends _$OrderLineCopyWithImpl<$Res, _$OrderLineImpl>
    implements _$$OrderLineImplCopyWith<$Res> {
  __$$OrderLineImplCopyWithImpl(
      _$OrderLineImpl _value, $Res Function(_$OrderLineImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
    Object? productName = null,
    Object? variantId = null,
    Object? size = null,
    Object? color = null,
    Object? quantity = null,
    Object? unitPriceMinor = null,
    Object? lineTotalMinor = null,
  }) {
    return _then(_$OrderLineImpl(
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      productName: null == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      variantId: null == variantId
          ? _value.variantId
          : variantId // ignore: cast_nullable_to_non_nullable
              as String,
      size: null == size
          ? _value.size
          : size // ignore: cast_nullable_to_non_nullable
              as String,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      unitPriceMinor: null == unitPriceMinor
          ? _value.unitPriceMinor
          : unitPriceMinor // ignore: cast_nullable_to_non_nullable
              as int,
      lineTotalMinor: null == lineTotalMinor
          ? _value.lineTotalMinor
          : lineTotalMinor // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderLineImpl implements _OrderLine {
  const _$OrderLineImpl(
      {required this.productId,
      required this.productName,
      required this.variantId,
      required this.size,
      required this.color,
      required this.quantity,
      required this.unitPriceMinor,
      required this.lineTotalMinor});

  factory _$OrderLineImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderLineImplFromJson(json);

  @override
  final String productId;
  @override
  final String productName;
  @override
  final String variantId;
  @override
  final String size;
  @override
  final String color;
  @override
  final int quantity;
  @override
  final int unitPriceMinor;
  @override
  final int lineTotalMinor;

  @override
  String toString() {
    return 'OrderLine(productId: $productId, productName: $productName, variantId: $variantId, size: $size, color: $color, quantity: $quantity, unitPriceMinor: $unitPriceMinor, lineTotalMinor: $lineTotalMinor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderLineImpl &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.variantId, variantId) ||
                other.variantId == variantId) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unitPriceMinor, unitPriceMinor) ||
                other.unitPriceMinor == unitPriceMinor) &&
            (identical(other.lineTotalMinor, lineTotalMinor) ||
                other.lineTotalMinor == lineTotalMinor));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, productId, productName,
      variantId, size, color, quantity, unitPriceMinor, lineTotalMinor);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderLineImplCopyWith<_$OrderLineImpl> get copyWith =>
      __$$OrderLineImplCopyWithImpl<_$OrderLineImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderLineImplToJson(
      this,
    );
  }
}

abstract class _OrderLine implements OrderLine {
  const factory _OrderLine(
      {required final String productId,
      required final String productName,
      required final String variantId,
      required final String size,
      required final String color,
      required final int quantity,
      required final int unitPriceMinor,
      required final int lineTotalMinor}) = _$OrderLineImpl;

  factory _OrderLine.fromJson(Map<String, dynamic> json) =
      _$OrderLineImpl.fromJson;

  @override
  String get productId;
  @override
  String get productName;
  @override
  String get variantId;
  @override
  String get size;
  @override
  String get color;
  @override
  int get quantity;
  @override
  int get unitPriceMinor;
  @override
  int get lineTotalMinor;
  @override
  @JsonKey(ignore: true)
  _$$OrderLineImplCopyWith<_$OrderLineImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SaleOrder _$SaleOrderFromJson(Map<String, dynamic> json) {
  return _SaleOrder.fromJson(json);
}

/// @nodoc
mixin _$SaleOrder {
  String get id => throw _privateConstructorUsedError;
  DateTime get createdAtUtc => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get paymentMethod => throw _privateConstructorUsedError;
  Money get total => throw _privateConstructorUsedError;
  List<OrderLine> get lines => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SaleOrderCopyWith<SaleOrder> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SaleOrderCopyWith<$Res> {
  factory $SaleOrderCopyWith(SaleOrder value, $Res Function(SaleOrder) then) =
      _$SaleOrderCopyWithImpl<$Res, SaleOrder>;
  @useResult
  $Res call(
      {String id,
      DateTime createdAtUtc,
      String status,
      String paymentMethod,
      Money total,
      List<OrderLine> lines});

  $MoneyCopyWith<$Res> get total;
}

/// @nodoc
class _$SaleOrderCopyWithImpl<$Res, $Val extends SaleOrder>
    implements $SaleOrderCopyWith<$Res> {
  _$SaleOrderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAtUtc = null,
    Object? status = null,
    Object? paymentMethod = null,
    Object? total = null,
    Object? lines = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      createdAtUtc: null == createdAtUtc
          ? _value.createdAtUtc
          : createdAtUtc // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as Money,
      lines: null == lines
          ? _value.lines
          : lines // ignore: cast_nullable_to_non_nullable
              as List<OrderLine>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $MoneyCopyWith<$Res> get total {
    return $MoneyCopyWith<$Res>(_value.total, (value) {
      return _then(_value.copyWith(total: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SaleOrderImplCopyWith<$Res>
    implements $SaleOrderCopyWith<$Res> {
  factory _$$SaleOrderImplCopyWith(
          _$SaleOrderImpl value, $Res Function(_$SaleOrderImpl) then) =
      __$$SaleOrderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      DateTime createdAtUtc,
      String status,
      String paymentMethod,
      Money total,
      List<OrderLine> lines});

  @override
  $MoneyCopyWith<$Res> get total;
}

/// @nodoc
class __$$SaleOrderImplCopyWithImpl<$Res>
    extends _$SaleOrderCopyWithImpl<$Res, _$SaleOrderImpl>
    implements _$$SaleOrderImplCopyWith<$Res> {
  __$$SaleOrderImplCopyWithImpl(
      _$SaleOrderImpl _value, $Res Function(_$SaleOrderImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAtUtc = null,
    Object? status = null,
    Object? paymentMethod = null,
    Object? total = null,
    Object? lines = null,
  }) {
    return _then(_$SaleOrderImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      createdAtUtc: null == createdAtUtc
          ? _value.createdAtUtc
          : createdAtUtc // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as Money,
      lines: null == lines
          ? _value._lines
          : lines // ignore: cast_nullable_to_non_nullable
              as List<OrderLine>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SaleOrderImpl implements _SaleOrder {
  const _$SaleOrderImpl(
      {required this.id,
      required this.createdAtUtc,
      required this.status,
      required this.paymentMethod,
      required this.total,
      required final List<OrderLine> lines})
      : _lines = lines;

  factory _$SaleOrderImpl.fromJson(Map<String, dynamic> json) =>
      _$$SaleOrderImplFromJson(json);

  @override
  final String id;
  @override
  final DateTime createdAtUtc;
  @override
  final String status;
  @override
  final String paymentMethod;
  @override
  final Money total;
  final List<OrderLine> _lines;
  @override
  List<OrderLine> get lines {
    if (_lines is EqualUnmodifiableListView) return _lines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lines);
  }

  @override
  String toString() {
    return 'SaleOrder(id: $id, createdAtUtc: $createdAtUtc, status: $status, paymentMethod: $paymentMethod, total: $total, lines: $lines)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SaleOrderImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAtUtc, createdAtUtc) ||
                other.createdAtUtc == createdAtUtc) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.total, total) || other.total == total) &&
            const DeepCollectionEquality().equals(other._lines, _lines));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, createdAtUtc, status,
      paymentMethod, total, const DeepCollectionEquality().hash(_lines));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SaleOrderImplCopyWith<_$SaleOrderImpl> get copyWith =>
      __$$SaleOrderImplCopyWithImpl<_$SaleOrderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SaleOrderImplToJson(
      this,
    );
  }
}

abstract class _SaleOrder implements SaleOrder {
  const factory _SaleOrder(
      {required final String id,
      required final DateTime createdAtUtc,
      required final String status,
      required final String paymentMethod,
      required final Money total,
      required final List<OrderLine> lines}) = _$SaleOrderImpl;

  factory _SaleOrder.fromJson(Map<String, dynamic> json) =
      _$SaleOrderImpl.fromJson;

  @override
  String get id;
  @override
  DateTime get createdAtUtc;
  @override
  String get status;
  @override
  String get paymentMethod;
  @override
  Money get total;
  @override
  List<OrderLine> get lines;
  @override
  @JsonKey(ignore: true)
  _$$SaleOrderImplCopyWith<_$SaleOrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CheckoutLine _$CheckoutLineFromJson(Map<String, dynamic> json) {
  return _CheckoutLine.fromJson(json);
}

/// @nodoc
mixin _$CheckoutLine {
  String get productId => throw _privateConstructorUsedError;
  String get variantId => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CheckoutLineCopyWith<CheckoutLine> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckoutLineCopyWith<$Res> {
  factory $CheckoutLineCopyWith(
          CheckoutLine value, $Res Function(CheckoutLine) then) =
      _$CheckoutLineCopyWithImpl<$Res, CheckoutLine>;
  @useResult
  $Res call({String productId, String variantId, int quantity});
}

/// @nodoc
class _$CheckoutLineCopyWithImpl<$Res, $Val extends CheckoutLine>
    implements $CheckoutLineCopyWith<$Res> {
  _$CheckoutLineCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
    Object? variantId = null,
    Object? quantity = null,
  }) {
    return _then(_value.copyWith(
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      variantId: null == variantId
          ? _value.variantId
          : variantId // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CheckoutLineImplCopyWith<$Res>
    implements $CheckoutLineCopyWith<$Res> {
  factory _$$CheckoutLineImplCopyWith(
          _$CheckoutLineImpl value, $Res Function(_$CheckoutLineImpl) then) =
      __$$CheckoutLineImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String productId, String variantId, int quantity});
}

/// @nodoc
class __$$CheckoutLineImplCopyWithImpl<$Res>
    extends _$CheckoutLineCopyWithImpl<$Res, _$CheckoutLineImpl>
    implements _$$CheckoutLineImplCopyWith<$Res> {
  __$$CheckoutLineImplCopyWithImpl(
      _$CheckoutLineImpl _value, $Res Function(_$CheckoutLineImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
    Object? variantId = null,
    Object? quantity = null,
  }) {
    return _then(_$CheckoutLineImpl(
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      variantId: null == variantId
          ? _value.variantId
          : variantId // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CheckoutLineImpl implements _CheckoutLine {
  const _$CheckoutLineImpl(
      {required this.productId,
      required this.variantId,
      required this.quantity});

  factory _$CheckoutLineImpl.fromJson(Map<String, dynamic> json) =>
      _$$CheckoutLineImplFromJson(json);

  @override
  final String productId;
  @override
  final String variantId;
  @override
  final int quantity;

  @override
  String toString() {
    return 'CheckoutLine(productId: $productId, variantId: $variantId, quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckoutLineImpl &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.variantId, variantId) ||
                other.variantId == variantId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, productId, variantId, quantity);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckoutLineImplCopyWith<_$CheckoutLineImpl> get copyWith =>
      __$$CheckoutLineImplCopyWithImpl<_$CheckoutLineImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CheckoutLineImplToJson(
      this,
    );
  }
}

abstract class _CheckoutLine implements CheckoutLine {
  const factory _CheckoutLine(
      {required final String productId,
      required final String variantId,
      required final int quantity}) = _$CheckoutLineImpl;

  factory _CheckoutLine.fromJson(Map<String, dynamic> json) =
      _$CheckoutLineImpl.fromJson;

  @override
  String get productId;
  @override
  String get variantId;
  @override
  int get quantity;
  @override
  @JsonKey(ignore: true)
  _$$CheckoutLineImplCopyWith<_$CheckoutLineImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CheckoutRequest _$CheckoutRequestFromJson(Map<String, dynamic> json) {
  return _CheckoutRequest.fromJson(json);
}

/// @nodoc
mixin _$CheckoutRequest {
  List<CheckoutLine> get lines => throw _privateConstructorUsedError;
  String get paymentMethod => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CheckoutRequestCopyWith<CheckoutRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckoutRequestCopyWith<$Res> {
  factory $CheckoutRequestCopyWith(
          CheckoutRequest value, $Res Function(CheckoutRequest) then) =
      _$CheckoutRequestCopyWithImpl<$Res, CheckoutRequest>;
  @useResult
  $Res call({List<CheckoutLine> lines, String paymentMethod});
}

/// @nodoc
class _$CheckoutRequestCopyWithImpl<$Res, $Val extends CheckoutRequest>
    implements $CheckoutRequestCopyWith<$Res> {
  _$CheckoutRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lines = null,
    Object? paymentMethod = null,
  }) {
    return _then(_value.copyWith(
      lines: null == lines
          ? _value.lines
          : lines // ignore: cast_nullable_to_non_nullable
              as List<CheckoutLine>,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CheckoutRequestImplCopyWith<$Res>
    implements $CheckoutRequestCopyWith<$Res> {
  factory _$$CheckoutRequestImplCopyWith(_$CheckoutRequestImpl value,
          $Res Function(_$CheckoutRequestImpl) then) =
      __$$CheckoutRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<CheckoutLine> lines, String paymentMethod});
}

/// @nodoc
class __$$CheckoutRequestImplCopyWithImpl<$Res>
    extends _$CheckoutRequestCopyWithImpl<$Res, _$CheckoutRequestImpl>
    implements _$$CheckoutRequestImplCopyWith<$Res> {
  __$$CheckoutRequestImplCopyWithImpl(
      _$CheckoutRequestImpl _value, $Res Function(_$CheckoutRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lines = null,
    Object? paymentMethod = null,
  }) {
    return _then(_$CheckoutRequestImpl(
      lines: null == lines
          ? _value._lines
          : lines // ignore: cast_nullable_to_non_nullable
              as List<CheckoutLine>,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CheckoutRequestImpl implements _CheckoutRequest {
  const _$CheckoutRequestImpl(
      {required final List<CheckoutLine> lines, required this.paymentMethod})
      : _lines = lines;

  factory _$CheckoutRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CheckoutRequestImplFromJson(json);

  final List<CheckoutLine> _lines;
  @override
  List<CheckoutLine> get lines {
    if (_lines is EqualUnmodifiableListView) return _lines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lines);
  }

  @override
  final String paymentMethod;

  @override
  String toString() {
    return 'CheckoutRequest(lines: $lines, paymentMethod: $paymentMethod)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckoutRequestImpl &&
            const DeepCollectionEquality().equals(other._lines, _lines) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_lines), paymentMethod);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckoutRequestImplCopyWith<_$CheckoutRequestImpl> get copyWith =>
      __$$CheckoutRequestImplCopyWithImpl<_$CheckoutRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CheckoutRequestImplToJson(
      this,
    );
  }
}

abstract class _CheckoutRequest implements CheckoutRequest {
  const factory _CheckoutRequest(
      {required final List<CheckoutLine> lines,
      required final String paymentMethod}) = _$CheckoutRequestImpl;

  factory _CheckoutRequest.fromJson(Map<String, dynamic> json) =
      _$CheckoutRequestImpl.fromJson;

  @override
  List<CheckoutLine> get lines;
  @override
  String get paymentMethod;
  @override
  @JsonKey(ignore: true)
  _$$CheckoutRequestImplCopyWith<_$CheckoutRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
