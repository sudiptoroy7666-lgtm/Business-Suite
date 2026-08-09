// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_ref.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CustomerRef _$CustomerRefFromJson(Map<String, dynamic> json) {
  return _CustomerRef.fromJson(json);
}

/// @nodoc
mixin _$CustomerRef {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CustomerRefCopyWith<CustomerRef> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomerRefCopyWith<$Res> {
  factory $CustomerRefCopyWith(
          CustomerRef value, $Res Function(CustomerRef) then) =
      _$CustomerRefCopyWithImpl<$Res, CustomerRef>;
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class _$CustomerRefCopyWithImpl<$Res, $Val extends CustomerRef>
    implements $CustomerRefCopyWith<$Res> {
  _$CustomerRefCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CustomerRefImplCopyWith<$Res>
    implements $CustomerRefCopyWith<$Res> {
  factory _$$CustomerRefImplCopyWith(
          _$CustomerRefImpl value, $Res Function(_$CustomerRefImpl) then) =
      __$$CustomerRefImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class __$$CustomerRefImplCopyWithImpl<$Res>
    extends _$CustomerRefCopyWithImpl<$Res, _$CustomerRefImpl>
    implements _$$CustomerRefImplCopyWith<$Res> {
  __$$CustomerRefImplCopyWithImpl(
      _$CustomerRefImpl _value, $Res Function(_$CustomerRefImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$CustomerRefImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CustomerRefImpl implements _CustomerRef {
  const _$CustomerRefImpl({required this.id, required this.name});

  factory _$CustomerRefImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomerRefImplFromJson(json);

  @override
  final String id;
  @override
  final String name;

  @override
  String toString() {
    return 'CustomerRef(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomerRefImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomerRefImplCopyWith<_$CustomerRefImpl> get copyWith =>
      __$$CustomerRefImplCopyWithImpl<_$CustomerRefImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CustomerRefImplToJson(
      this,
    );
  }
}

abstract class _CustomerRef implements CustomerRef {
  const factory _CustomerRef(
      {required final String id,
      required final String name}) = _$CustomerRefImpl;

  factory _CustomerRef.fromJson(Map<String, dynamic> json) =
      _$CustomerRefImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$CustomerRefImplCopyWith<_$CustomerRefImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
