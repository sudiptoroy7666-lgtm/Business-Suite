// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pos_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PosProduct _$PosProductFromJson(Map<String, dynamic> json) {
  return _PosProduct.fromJson(json);
}

/// @nodoc
mixin _$PosProduct {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get sku => throw _privateConstructorUsedError;
  int get priceMinor => throw _privateConstructorUsedError;
  int get stock => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PosProductCopyWith<PosProduct> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PosProductCopyWith<$Res> {
  factory $PosProductCopyWith(
          PosProduct value, $Res Function(PosProduct) then) =
      _$PosProductCopyWithImpl<$Res, PosProduct>;
  @useResult
  $Res call(
      {String id,
      String name,
      String sku,
      int priceMinor,
      int stock,
      String currency});
}

/// @nodoc
class _$PosProductCopyWithImpl<$Res, $Val extends PosProduct>
    implements $PosProductCopyWith<$Res> {
  _$PosProductCopyWithImpl(this._value, this._then);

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
    Object? priceMinor = null,
    Object? stock = null,
    Object? currency = null,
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
      priceMinor: null == priceMinor
          ? _value.priceMinor
          : priceMinor // ignore: cast_nullable_to_non_nullable
              as int,
      stock: null == stock
          ? _value.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as int,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PosProductImplCopyWith<$Res>
    implements $PosProductCopyWith<$Res> {
  factory _$$PosProductImplCopyWith(
          _$PosProductImpl value, $Res Function(_$PosProductImpl) then) =
      __$$PosProductImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String sku,
      int priceMinor,
      int stock,
      String currency});
}

/// @nodoc
class __$$PosProductImplCopyWithImpl<$Res>
    extends _$PosProductCopyWithImpl<$Res, _$PosProductImpl>
    implements _$$PosProductImplCopyWith<$Res> {
  __$$PosProductImplCopyWithImpl(
      _$PosProductImpl _value, $Res Function(_$PosProductImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? sku = null,
    Object? priceMinor = null,
    Object? stock = null,
    Object? currency = null,
  }) {
    return _then(_$PosProductImpl(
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
      priceMinor: null == priceMinor
          ? _value.priceMinor
          : priceMinor // ignore: cast_nullable_to_non_nullable
              as int,
      stock: null == stock
          ? _value.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as int,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PosProductImpl implements _PosProduct {
  const _$PosProductImpl(
      {required this.id,
      required this.name,
      required this.sku,
      required this.priceMinor,
      required this.stock,
      this.currency = 'USD'});

  factory _$PosProductImpl.fromJson(Map<String, dynamic> json) =>
      _$$PosProductImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String sku;
  @override
  final int priceMinor;
  @override
  final int stock;
  @override
  @JsonKey()
  final String currency;

  @override
  String toString() {
    return 'PosProduct(id: $id, name: $name, sku: $sku, priceMinor: $priceMinor, stock: $stock, currency: $currency)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PosProductImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.sku, sku) || other.sku == sku) &&
            (identical(other.priceMinor, priceMinor) ||
                other.priceMinor == priceMinor) &&
            (identical(other.stock, stock) || other.stock == stock) &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, sku, priceMinor, stock, currency);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PosProductImplCopyWith<_$PosProductImpl> get copyWith =>
      __$$PosProductImplCopyWithImpl<_$PosProductImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PosProductImplToJson(
      this,
    );
  }
}

abstract class _PosProduct implements PosProduct {
  const factory _PosProduct(
      {required final String id,
      required final String name,
      required final String sku,
      required final int priceMinor,
      required final int stock,
      final String currency}) = _$PosProductImpl;

  factory _PosProduct.fromJson(Map<String, dynamic> json) =
      _$PosProductImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get sku;
  @override
  int get priceMinor;
  @override
  int get stock;
  @override
  String get currency;
  @override
  @JsonKey(ignore: true)
  _$$PosProductImplCopyWith<_$PosProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CartItem _$CartItemFromJson(Map<String, dynamic> json) {
  return _CartItem.fromJson(json);
}

/// @nodoc
mixin _$CartItem {
  PosProduct get product => throw _privateConstructorUsedError;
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
  $Res call({PosProduct product, int quantity});

  $PosProductCopyWith<$Res> get product;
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
    Object? quantity = null,
  }) {
    return _then(_value.copyWith(
      product: null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as PosProduct,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PosProductCopyWith<$Res> get product {
    return $PosProductCopyWith<$Res>(_value.product, (value) {
      return _then(_value.copyWith(product: value) as $Val);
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
  $Res call({PosProduct product, int quantity});

  @override
  $PosProductCopyWith<$Res> get product;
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
    Object? quantity = null,
  }) {
    return _then(_$CartItemImpl(
      product: null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as PosProduct,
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
  const _$CartItemImpl({required this.product, this.quantity = 1});

  factory _$CartItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$CartItemImplFromJson(json);

  @override
  final PosProduct product;
  @override
  @JsonKey()
  final int quantity;

  @override
  String toString() {
    return 'CartItem(product: $product, quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CartItemImpl &&
            (identical(other.product, product) || other.product == product) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, product, quantity);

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
      {required final PosProduct product, final int quantity}) = _$CartItemImpl;

  factory _CartItem.fromJson(Map<String, dynamic> json) =
      _$CartItemImpl.fromJson;

  @override
  PosProduct get product;
  @override
  int get quantity;
  @override
  @JsonKey(ignore: true)
  _$$CartItemImplCopyWith<_$CartItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CheckoutLine _$CheckoutLineFromJson(Map<String, dynamic> json) {
  return _CheckoutLine.fromJson(json);
}

/// @nodoc
mixin _$CheckoutLine {
  String get productId => throw _privateConstructorUsedError;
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
  $Res call({String productId, int quantity});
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
    Object? quantity = null,
  }) {
    return _then(_value.copyWith(
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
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
  $Res call({String productId, int quantity});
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
    Object? quantity = null,
  }) {
    return _then(_$CheckoutLineImpl(
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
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
  const _$CheckoutLineImpl({required this.productId, required this.quantity});

  factory _$CheckoutLineImpl.fromJson(Map<String, dynamic> json) =>
      _$$CheckoutLineImplFromJson(json);

  @override
  final String productId;
  @override
  final int quantity;

  @override
  String toString() {
    return 'CheckoutLine(productId: $productId, quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckoutLineImpl &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, productId, quantity);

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
      required final int quantity}) = _$CheckoutLineImpl;

  factory _CheckoutLine.fromJson(Map<String, dynamic> json) =
      _$CheckoutLineImpl.fromJson;

  @override
  String get productId;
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

OrderLine _$OrderLineFromJson(Map<String, dynamic> json) {
  return _OrderLine.fromJson(json);
}

/// @nodoc
mixin _$OrderLine {
  String get productId => throw _privateConstructorUsedError;
  String get productName => throw _privateConstructorUsedError;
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
  final int quantity;
  @override
  final int unitPriceMinor;
  @override
  final int lineTotalMinor;

  @override
  String toString() {
    return 'OrderLine(productId: $productId, productName: $productName, quantity: $quantity, unitPriceMinor: $unitPriceMinor, lineTotalMinor: $lineTotalMinor)';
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
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unitPriceMinor, unitPriceMinor) ||
                other.unitPriceMinor == unitPriceMinor) &&
            (identical(other.lineTotalMinor, lineTotalMinor) ||
                other.lineTotalMinor == lineTotalMinor));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, productId, productName, quantity,
      unitPriceMinor, lineTotalMinor);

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

PosOrder _$PosOrderFromJson(Map<String, dynamic> json) {
  return _PosOrder.fromJson(json);
}

/// @nodoc
mixin _$PosOrder {
  String get id => throw _privateConstructorUsedError;
  String get createdAtUtc => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get paymentMethod => throw _privateConstructorUsedError;
  Money get total => throw _privateConstructorUsedError;
  List<OrderLine> get lines => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PosOrderCopyWith<PosOrder> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PosOrderCopyWith<$Res> {
  factory $PosOrderCopyWith(PosOrder value, $Res Function(PosOrder) then) =
      _$PosOrderCopyWithImpl<$Res, PosOrder>;
  @useResult
  $Res call(
      {String id,
      String createdAtUtc,
      String status,
      String paymentMethod,
      Money total,
      List<OrderLine> lines});

  $MoneyCopyWith<$Res> get total;
}

/// @nodoc
class _$PosOrderCopyWithImpl<$Res, $Val extends PosOrder>
    implements $PosOrderCopyWith<$Res> {
  _$PosOrderCopyWithImpl(this._value, this._then);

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
              as String,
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
abstract class _$$PosOrderImplCopyWith<$Res>
    implements $PosOrderCopyWith<$Res> {
  factory _$$PosOrderImplCopyWith(
          _$PosOrderImpl value, $Res Function(_$PosOrderImpl) then) =
      __$$PosOrderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String createdAtUtc,
      String status,
      String paymentMethod,
      Money total,
      List<OrderLine> lines});

  @override
  $MoneyCopyWith<$Res> get total;
}

/// @nodoc
class __$$PosOrderImplCopyWithImpl<$Res>
    extends _$PosOrderCopyWithImpl<$Res, _$PosOrderImpl>
    implements _$$PosOrderImplCopyWith<$Res> {
  __$$PosOrderImplCopyWithImpl(
      _$PosOrderImpl _value, $Res Function(_$PosOrderImpl) _then)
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
    return _then(_$PosOrderImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      createdAtUtc: null == createdAtUtc
          ? _value.createdAtUtc
          : createdAtUtc // ignore: cast_nullable_to_non_nullable
              as String,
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
class _$PosOrderImpl implements _PosOrder {
  const _$PosOrderImpl(
      {required this.id,
      required this.createdAtUtc,
      required this.status,
      required this.paymentMethod,
      required this.total,
      required final List<OrderLine> lines})
      : _lines = lines;

  factory _$PosOrderImpl.fromJson(Map<String, dynamic> json) =>
      _$$PosOrderImplFromJson(json);

  @override
  final String id;
  @override
  final String createdAtUtc;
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
    return 'PosOrder(id: $id, createdAtUtc: $createdAtUtc, status: $status, paymentMethod: $paymentMethod, total: $total, lines: $lines)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PosOrderImpl &&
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
  _$$PosOrderImplCopyWith<_$PosOrderImpl> get copyWith =>
      __$$PosOrderImplCopyWithImpl<_$PosOrderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PosOrderImplToJson(
      this,
    );
  }
}

abstract class _PosOrder implements PosOrder {
  const factory _PosOrder(
      {required final String id,
      required final String createdAtUtc,
      required final String status,
      required final String paymentMethod,
      required final Money total,
      required final List<OrderLine> lines}) = _$PosOrderImpl;

  factory _PosOrder.fromJson(Map<String, dynamic> json) =
      _$PosOrderImpl.fromJson;

  @override
  String get id;
  @override
  String get createdAtUtc;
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
  _$$PosOrderImplCopyWith<_$PosOrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
