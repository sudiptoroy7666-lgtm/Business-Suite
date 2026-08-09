// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'api_exception.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AppException {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) network,
    required TResult Function(String? message) timeout,
    required TResult Function(String? message) unauthorized,
    required TResult Function(String reason) forbidden,
    required TResult Function(String? message) notFound,
    required TResult Function(Map<String, String> fieldErrors) validation,
    required TResult Function(String code, String message) businessRule,
    required TResult Function(String traceId, String? message) server,
    required TResult Function(String raw) unexpected,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? network,
    TResult? Function(String? message)? timeout,
    TResult? Function(String? message)? unauthorized,
    TResult? Function(String reason)? forbidden,
    TResult? Function(String? message)? notFound,
    TResult? Function(Map<String, String> fieldErrors)? validation,
    TResult? Function(String code, String message)? businessRule,
    TResult? Function(String traceId, String? message)? server,
    TResult? Function(String raw)? unexpected,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? network,
    TResult Function(String? message)? timeout,
    TResult Function(String? message)? unauthorized,
    TResult Function(String reason)? forbidden,
    TResult Function(String? message)? notFound,
    TResult Function(Map<String, String> fieldErrors)? validation,
    TResult Function(String code, String message)? businessRule,
    TResult Function(String traceId, String? message)? server,
    TResult Function(String raw)? unexpected,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkException value) network,
    required TResult Function(TimeoutException value) timeout,
    required TResult Function(UnauthorizedException value) unauthorized,
    required TResult Function(ForbiddenException value) forbidden,
    required TResult Function(NotFoundException value) notFound,
    required TResult Function(ValidationException value) validation,
    required TResult Function(BusinessRuleException value) businessRule,
    required TResult Function(ServerException value) server,
    required TResult Function(UnexpectedException value) unexpected,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkException value)? network,
    TResult? Function(TimeoutException value)? timeout,
    TResult? Function(UnauthorizedException value)? unauthorized,
    TResult? Function(ForbiddenException value)? forbidden,
    TResult? Function(NotFoundException value)? notFound,
    TResult? Function(ValidationException value)? validation,
    TResult? Function(BusinessRuleException value)? businessRule,
    TResult? Function(ServerException value)? server,
    TResult? Function(UnexpectedException value)? unexpected,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkException value)? network,
    TResult Function(TimeoutException value)? timeout,
    TResult Function(UnauthorizedException value)? unauthorized,
    TResult Function(ForbiddenException value)? forbidden,
    TResult Function(NotFoundException value)? notFound,
    TResult Function(ValidationException value)? validation,
    TResult Function(BusinessRuleException value)? businessRule,
    TResult Function(ServerException value)? server,
    TResult Function(UnexpectedException value)? unexpected,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppExceptionCopyWith<$Res> {
  factory $AppExceptionCopyWith(
          AppException value, $Res Function(AppException) then) =
      _$AppExceptionCopyWithImpl<$Res, AppException>;
}

/// @nodoc
class _$AppExceptionCopyWithImpl<$Res, $Val extends AppException>
    implements $AppExceptionCopyWith<$Res> {
  _$AppExceptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$NetworkExceptionImplCopyWith<$Res> {
  factory _$$NetworkExceptionImplCopyWith(_$NetworkExceptionImpl value,
          $Res Function(_$NetworkExceptionImpl) then) =
      __$$NetworkExceptionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$NetworkExceptionImplCopyWithImpl<$Res>
    extends _$AppExceptionCopyWithImpl<$Res, _$NetworkExceptionImpl>
    implements _$$NetworkExceptionImplCopyWith<$Res> {
  __$$NetworkExceptionImplCopyWithImpl(_$NetworkExceptionImpl _value,
      $Res Function(_$NetworkExceptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$NetworkExceptionImpl(
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$NetworkExceptionImpl implements NetworkException {
  const _$NetworkExceptionImpl([this.message]);

  @override
  final String? message;

  @override
  String toString() {
    return 'AppException.network(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NetworkExceptionImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NetworkExceptionImplCopyWith<_$NetworkExceptionImpl> get copyWith =>
      __$$NetworkExceptionImplCopyWithImpl<_$NetworkExceptionImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) network,
    required TResult Function(String? message) timeout,
    required TResult Function(String? message) unauthorized,
    required TResult Function(String reason) forbidden,
    required TResult Function(String? message) notFound,
    required TResult Function(Map<String, String> fieldErrors) validation,
    required TResult Function(String code, String message) businessRule,
    required TResult Function(String traceId, String? message) server,
    required TResult Function(String raw) unexpected,
  }) {
    return network(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? network,
    TResult? Function(String? message)? timeout,
    TResult? Function(String? message)? unauthorized,
    TResult? Function(String reason)? forbidden,
    TResult? Function(String? message)? notFound,
    TResult? Function(Map<String, String> fieldErrors)? validation,
    TResult? Function(String code, String message)? businessRule,
    TResult? Function(String traceId, String? message)? server,
    TResult? Function(String raw)? unexpected,
  }) {
    return network?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? network,
    TResult Function(String? message)? timeout,
    TResult Function(String? message)? unauthorized,
    TResult Function(String reason)? forbidden,
    TResult Function(String? message)? notFound,
    TResult Function(Map<String, String> fieldErrors)? validation,
    TResult Function(String code, String message)? businessRule,
    TResult Function(String traceId, String? message)? server,
    TResult Function(String raw)? unexpected,
    required TResult orElse(),
  }) {
    if (network != null) {
      return network(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkException value) network,
    required TResult Function(TimeoutException value) timeout,
    required TResult Function(UnauthorizedException value) unauthorized,
    required TResult Function(ForbiddenException value) forbidden,
    required TResult Function(NotFoundException value) notFound,
    required TResult Function(ValidationException value) validation,
    required TResult Function(BusinessRuleException value) businessRule,
    required TResult Function(ServerException value) server,
    required TResult Function(UnexpectedException value) unexpected,
  }) {
    return network(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkException value)? network,
    TResult? Function(TimeoutException value)? timeout,
    TResult? Function(UnauthorizedException value)? unauthorized,
    TResult? Function(ForbiddenException value)? forbidden,
    TResult? Function(NotFoundException value)? notFound,
    TResult? Function(ValidationException value)? validation,
    TResult? Function(BusinessRuleException value)? businessRule,
    TResult? Function(ServerException value)? server,
    TResult? Function(UnexpectedException value)? unexpected,
  }) {
    return network?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkException value)? network,
    TResult Function(TimeoutException value)? timeout,
    TResult Function(UnauthorizedException value)? unauthorized,
    TResult Function(ForbiddenException value)? forbidden,
    TResult Function(NotFoundException value)? notFound,
    TResult Function(ValidationException value)? validation,
    TResult Function(BusinessRuleException value)? businessRule,
    TResult Function(ServerException value)? server,
    TResult Function(UnexpectedException value)? unexpected,
    required TResult orElse(),
  }) {
    if (network != null) {
      return network(this);
    }
    return orElse();
  }
}

abstract class NetworkException implements AppException {
  const factory NetworkException([final String? message]) =
      _$NetworkExceptionImpl;

  String? get message;
  @JsonKey(ignore: true)
  _$$NetworkExceptionImplCopyWith<_$NetworkExceptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TimeoutExceptionImplCopyWith<$Res> {
  factory _$$TimeoutExceptionImplCopyWith(_$TimeoutExceptionImpl value,
          $Res Function(_$TimeoutExceptionImpl) then) =
      __$$TimeoutExceptionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$TimeoutExceptionImplCopyWithImpl<$Res>
    extends _$AppExceptionCopyWithImpl<$Res, _$TimeoutExceptionImpl>
    implements _$$TimeoutExceptionImplCopyWith<$Res> {
  __$$TimeoutExceptionImplCopyWithImpl(_$TimeoutExceptionImpl _value,
      $Res Function(_$TimeoutExceptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$TimeoutExceptionImpl(
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$TimeoutExceptionImpl implements TimeoutException {
  const _$TimeoutExceptionImpl([this.message]);

  @override
  final String? message;

  @override
  String toString() {
    return 'AppException.timeout(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TimeoutExceptionImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TimeoutExceptionImplCopyWith<_$TimeoutExceptionImpl> get copyWith =>
      __$$TimeoutExceptionImplCopyWithImpl<_$TimeoutExceptionImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) network,
    required TResult Function(String? message) timeout,
    required TResult Function(String? message) unauthorized,
    required TResult Function(String reason) forbidden,
    required TResult Function(String? message) notFound,
    required TResult Function(Map<String, String> fieldErrors) validation,
    required TResult Function(String code, String message) businessRule,
    required TResult Function(String traceId, String? message) server,
    required TResult Function(String raw) unexpected,
  }) {
    return timeout(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? network,
    TResult? Function(String? message)? timeout,
    TResult? Function(String? message)? unauthorized,
    TResult? Function(String reason)? forbidden,
    TResult? Function(String? message)? notFound,
    TResult? Function(Map<String, String> fieldErrors)? validation,
    TResult? Function(String code, String message)? businessRule,
    TResult? Function(String traceId, String? message)? server,
    TResult? Function(String raw)? unexpected,
  }) {
    return timeout?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? network,
    TResult Function(String? message)? timeout,
    TResult Function(String? message)? unauthorized,
    TResult Function(String reason)? forbidden,
    TResult Function(String? message)? notFound,
    TResult Function(Map<String, String> fieldErrors)? validation,
    TResult Function(String code, String message)? businessRule,
    TResult Function(String traceId, String? message)? server,
    TResult Function(String raw)? unexpected,
    required TResult orElse(),
  }) {
    if (timeout != null) {
      return timeout(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkException value) network,
    required TResult Function(TimeoutException value) timeout,
    required TResult Function(UnauthorizedException value) unauthorized,
    required TResult Function(ForbiddenException value) forbidden,
    required TResult Function(NotFoundException value) notFound,
    required TResult Function(ValidationException value) validation,
    required TResult Function(BusinessRuleException value) businessRule,
    required TResult Function(ServerException value) server,
    required TResult Function(UnexpectedException value) unexpected,
  }) {
    return timeout(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkException value)? network,
    TResult? Function(TimeoutException value)? timeout,
    TResult? Function(UnauthorizedException value)? unauthorized,
    TResult? Function(ForbiddenException value)? forbidden,
    TResult? Function(NotFoundException value)? notFound,
    TResult? Function(ValidationException value)? validation,
    TResult? Function(BusinessRuleException value)? businessRule,
    TResult? Function(ServerException value)? server,
    TResult? Function(UnexpectedException value)? unexpected,
  }) {
    return timeout?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkException value)? network,
    TResult Function(TimeoutException value)? timeout,
    TResult Function(UnauthorizedException value)? unauthorized,
    TResult Function(ForbiddenException value)? forbidden,
    TResult Function(NotFoundException value)? notFound,
    TResult Function(ValidationException value)? validation,
    TResult Function(BusinessRuleException value)? businessRule,
    TResult Function(ServerException value)? server,
    TResult Function(UnexpectedException value)? unexpected,
    required TResult orElse(),
  }) {
    if (timeout != null) {
      return timeout(this);
    }
    return orElse();
  }
}

abstract class TimeoutException implements AppException {
  const factory TimeoutException([final String? message]) =
      _$TimeoutExceptionImpl;

  String? get message;
  @JsonKey(ignore: true)
  _$$TimeoutExceptionImplCopyWith<_$TimeoutExceptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnauthorizedExceptionImplCopyWith<$Res> {
  factory _$$UnauthorizedExceptionImplCopyWith(
          _$UnauthorizedExceptionImpl value,
          $Res Function(_$UnauthorizedExceptionImpl) then) =
      __$$UnauthorizedExceptionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$UnauthorizedExceptionImplCopyWithImpl<$Res>
    extends _$AppExceptionCopyWithImpl<$Res, _$UnauthorizedExceptionImpl>
    implements _$$UnauthorizedExceptionImplCopyWith<$Res> {
  __$$UnauthorizedExceptionImplCopyWithImpl(_$UnauthorizedExceptionImpl _value,
      $Res Function(_$UnauthorizedExceptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$UnauthorizedExceptionImpl(
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$UnauthorizedExceptionImpl implements UnauthorizedException {
  const _$UnauthorizedExceptionImpl([this.message]);

  @override
  final String? message;

  @override
  String toString() {
    return 'AppException.unauthorized(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnauthorizedExceptionImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UnauthorizedExceptionImplCopyWith<_$UnauthorizedExceptionImpl>
      get copyWith => __$$UnauthorizedExceptionImplCopyWithImpl<
          _$UnauthorizedExceptionImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) network,
    required TResult Function(String? message) timeout,
    required TResult Function(String? message) unauthorized,
    required TResult Function(String reason) forbidden,
    required TResult Function(String? message) notFound,
    required TResult Function(Map<String, String> fieldErrors) validation,
    required TResult Function(String code, String message) businessRule,
    required TResult Function(String traceId, String? message) server,
    required TResult Function(String raw) unexpected,
  }) {
    return unauthorized(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? network,
    TResult? Function(String? message)? timeout,
    TResult? Function(String? message)? unauthorized,
    TResult? Function(String reason)? forbidden,
    TResult? Function(String? message)? notFound,
    TResult? Function(Map<String, String> fieldErrors)? validation,
    TResult? Function(String code, String message)? businessRule,
    TResult? Function(String traceId, String? message)? server,
    TResult? Function(String raw)? unexpected,
  }) {
    return unauthorized?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? network,
    TResult Function(String? message)? timeout,
    TResult Function(String? message)? unauthorized,
    TResult Function(String reason)? forbidden,
    TResult Function(String? message)? notFound,
    TResult Function(Map<String, String> fieldErrors)? validation,
    TResult Function(String code, String message)? businessRule,
    TResult Function(String traceId, String? message)? server,
    TResult Function(String raw)? unexpected,
    required TResult orElse(),
  }) {
    if (unauthorized != null) {
      return unauthorized(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkException value) network,
    required TResult Function(TimeoutException value) timeout,
    required TResult Function(UnauthorizedException value) unauthorized,
    required TResult Function(ForbiddenException value) forbidden,
    required TResult Function(NotFoundException value) notFound,
    required TResult Function(ValidationException value) validation,
    required TResult Function(BusinessRuleException value) businessRule,
    required TResult Function(ServerException value) server,
    required TResult Function(UnexpectedException value) unexpected,
  }) {
    return unauthorized(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkException value)? network,
    TResult? Function(TimeoutException value)? timeout,
    TResult? Function(UnauthorizedException value)? unauthorized,
    TResult? Function(ForbiddenException value)? forbidden,
    TResult? Function(NotFoundException value)? notFound,
    TResult? Function(ValidationException value)? validation,
    TResult? Function(BusinessRuleException value)? businessRule,
    TResult? Function(ServerException value)? server,
    TResult? Function(UnexpectedException value)? unexpected,
  }) {
    return unauthorized?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkException value)? network,
    TResult Function(TimeoutException value)? timeout,
    TResult Function(UnauthorizedException value)? unauthorized,
    TResult Function(ForbiddenException value)? forbidden,
    TResult Function(NotFoundException value)? notFound,
    TResult Function(ValidationException value)? validation,
    TResult Function(BusinessRuleException value)? businessRule,
    TResult Function(ServerException value)? server,
    TResult Function(UnexpectedException value)? unexpected,
    required TResult orElse(),
  }) {
    if (unauthorized != null) {
      return unauthorized(this);
    }
    return orElse();
  }
}

abstract class UnauthorizedException implements AppException {
  const factory UnauthorizedException([final String? message]) =
      _$UnauthorizedExceptionImpl;

  String? get message;
  @JsonKey(ignore: true)
  _$$UnauthorizedExceptionImplCopyWith<_$UnauthorizedExceptionImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ForbiddenExceptionImplCopyWith<$Res> {
  factory _$$ForbiddenExceptionImplCopyWith(_$ForbiddenExceptionImpl value,
          $Res Function(_$ForbiddenExceptionImpl) then) =
      __$$ForbiddenExceptionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String reason});
}

/// @nodoc
class __$$ForbiddenExceptionImplCopyWithImpl<$Res>
    extends _$AppExceptionCopyWithImpl<$Res, _$ForbiddenExceptionImpl>
    implements _$$ForbiddenExceptionImplCopyWith<$Res> {
  __$$ForbiddenExceptionImplCopyWithImpl(_$ForbiddenExceptionImpl _value,
      $Res Function(_$ForbiddenExceptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reason = null,
  }) {
    return _then(_$ForbiddenExceptionImpl(
      null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ForbiddenExceptionImpl implements ForbiddenException {
  const _$ForbiddenExceptionImpl(this.reason);

  @override
  final String reason;

  @override
  String toString() {
    return 'AppException.forbidden(reason: $reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ForbiddenExceptionImpl &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @override
  int get hashCode => Object.hash(runtimeType, reason);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ForbiddenExceptionImplCopyWith<_$ForbiddenExceptionImpl> get copyWith =>
      __$$ForbiddenExceptionImplCopyWithImpl<_$ForbiddenExceptionImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) network,
    required TResult Function(String? message) timeout,
    required TResult Function(String? message) unauthorized,
    required TResult Function(String reason) forbidden,
    required TResult Function(String? message) notFound,
    required TResult Function(Map<String, String> fieldErrors) validation,
    required TResult Function(String code, String message) businessRule,
    required TResult Function(String traceId, String? message) server,
    required TResult Function(String raw) unexpected,
  }) {
    return forbidden(reason);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? network,
    TResult? Function(String? message)? timeout,
    TResult? Function(String? message)? unauthorized,
    TResult? Function(String reason)? forbidden,
    TResult? Function(String? message)? notFound,
    TResult? Function(Map<String, String> fieldErrors)? validation,
    TResult? Function(String code, String message)? businessRule,
    TResult? Function(String traceId, String? message)? server,
    TResult? Function(String raw)? unexpected,
  }) {
    return forbidden?.call(reason);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? network,
    TResult Function(String? message)? timeout,
    TResult Function(String? message)? unauthorized,
    TResult Function(String reason)? forbidden,
    TResult Function(String? message)? notFound,
    TResult Function(Map<String, String> fieldErrors)? validation,
    TResult Function(String code, String message)? businessRule,
    TResult Function(String traceId, String? message)? server,
    TResult Function(String raw)? unexpected,
    required TResult orElse(),
  }) {
    if (forbidden != null) {
      return forbidden(reason);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkException value) network,
    required TResult Function(TimeoutException value) timeout,
    required TResult Function(UnauthorizedException value) unauthorized,
    required TResult Function(ForbiddenException value) forbidden,
    required TResult Function(NotFoundException value) notFound,
    required TResult Function(ValidationException value) validation,
    required TResult Function(BusinessRuleException value) businessRule,
    required TResult Function(ServerException value) server,
    required TResult Function(UnexpectedException value) unexpected,
  }) {
    return forbidden(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkException value)? network,
    TResult? Function(TimeoutException value)? timeout,
    TResult? Function(UnauthorizedException value)? unauthorized,
    TResult? Function(ForbiddenException value)? forbidden,
    TResult? Function(NotFoundException value)? notFound,
    TResult? Function(ValidationException value)? validation,
    TResult? Function(BusinessRuleException value)? businessRule,
    TResult? Function(ServerException value)? server,
    TResult? Function(UnexpectedException value)? unexpected,
  }) {
    return forbidden?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkException value)? network,
    TResult Function(TimeoutException value)? timeout,
    TResult Function(UnauthorizedException value)? unauthorized,
    TResult Function(ForbiddenException value)? forbidden,
    TResult Function(NotFoundException value)? notFound,
    TResult Function(ValidationException value)? validation,
    TResult Function(BusinessRuleException value)? businessRule,
    TResult Function(ServerException value)? server,
    TResult Function(UnexpectedException value)? unexpected,
    required TResult orElse(),
  }) {
    if (forbidden != null) {
      return forbidden(this);
    }
    return orElse();
  }
}

abstract class ForbiddenException implements AppException {
  const factory ForbiddenException(final String reason) =
      _$ForbiddenExceptionImpl;

  String get reason;
  @JsonKey(ignore: true)
  _$$ForbiddenExceptionImplCopyWith<_$ForbiddenExceptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$NotFoundExceptionImplCopyWith<$Res> {
  factory _$$NotFoundExceptionImplCopyWith(_$NotFoundExceptionImpl value,
          $Res Function(_$NotFoundExceptionImpl) then) =
      __$$NotFoundExceptionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$NotFoundExceptionImplCopyWithImpl<$Res>
    extends _$AppExceptionCopyWithImpl<$Res, _$NotFoundExceptionImpl>
    implements _$$NotFoundExceptionImplCopyWith<$Res> {
  __$$NotFoundExceptionImplCopyWithImpl(_$NotFoundExceptionImpl _value,
      $Res Function(_$NotFoundExceptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$NotFoundExceptionImpl(
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$NotFoundExceptionImpl implements NotFoundException {
  const _$NotFoundExceptionImpl([this.message]);

  @override
  final String? message;

  @override
  String toString() {
    return 'AppException.notFound(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotFoundExceptionImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NotFoundExceptionImplCopyWith<_$NotFoundExceptionImpl> get copyWith =>
      __$$NotFoundExceptionImplCopyWithImpl<_$NotFoundExceptionImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) network,
    required TResult Function(String? message) timeout,
    required TResult Function(String? message) unauthorized,
    required TResult Function(String reason) forbidden,
    required TResult Function(String? message) notFound,
    required TResult Function(Map<String, String> fieldErrors) validation,
    required TResult Function(String code, String message) businessRule,
    required TResult Function(String traceId, String? message) server,
    required TResult Function(String raw) unexpected,
  }) {
    return notFound(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? network,
    TResult? Function(String? message)? timeout,
    TResult? Function(String? message)? unauthorized,
    TResult? Function(String reason)? forbidden,
    TResult? Function(String? message)? notFound,
    TResult? Function(Map<String, String> fieldErrors)? validation,
    TResult? Function(String code, String message)? businessRule,
    TResult? Function(String traceId, String? message)? server,
    TResult? Function(String raw)? unexpected,
  }) {
    return notFound?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? network,
    TResult Function(String? message)? timeout,
    TResult Function(String? message)? unauthorized,
    TResult Function(String reason)? forbidden,
    TResult Function(String? message)? notFound,
    TResult Function(Map<String, String> fieldErrors)? validation,
    TResult Function(String code, String message)? businessRule,
    TResult Function(String traceId, String? message)? server,
    TResult Function(String raw)? unexpected,
    required TResult orElse(),
  }) {
    if (notFound != null) {
      return notFound(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkException value) network,
    required TResult Function(TimeoutException value) timeout,
    required TResult Function(UnauthorizedException value) unauthorized,
    required TResult Function(ForbiddenException value) forbidden,
    required TResult Function(NotFoundException value) notFound,
    required TResult Function(ValidationException value) validation,
    required TResult Function(BusinessRuleException value) businessRule,
    required TResult Function(ServerException value) server,
    required TResult Function(UnexpectedException value) unexpected,
  }) {
    return notFound(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkException value)? network,
    TResult? Function(TimeoutException value)? timeout,
    TResult? Function(UnauthorizedException value)? unauthorized,
    TResult? Function(ForbiddenException value)? forbidden,
    TResult? Function(NotFoundException value)? notFound,
    TResult? Function(ValidationException value)? validation,
    TResult? Function(BusinessRuleException value)? businessRule,
    TResult? Function(ServerException value)? server,
    TResult? Function(UnexpectedException value)? unexpected,
  }) {
    return notFound?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkException value)? network,
    TResult Function(TimeoutException value)? timeout,
    TResult Function(UnauthorizedException value)? unauthorized,
    TResult Function(ForbiddenException value)? forbidden,
    TResult Function(NotFoundException value)? notFound,
    TResult Function(ValidationException value)? validation,
    TResult Function(BusinessRuleException value)? businessRule,
    TResult Function(ServerException value)? server,
    TResult Function(UnexpectedException value)? unexpected,
    required TResult orElse(),
  }) {
    if (notFound != null) {
      return notFound(this);
    }
    return orElse();
  }
}

abstract class NotFoundException implements AppException {
  const factory NotFoundException([final String? message]) =
      _$NotFoundExceptionImpl;

  String? get message;
  @JsonKey(ignore: true)
  _$$NotFoundExceptionImplCopyWith<_$NotFoundExceptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ValidationExceptionImplCopyWith<$Res> {
  factory _$$ValidationExceptionImplCopyWith(_$ValidationExceptionImpl value,
          $Res Function(_$ValidationExceptionImpl) then) =
      __$$ValidationExceptionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Map<String, String> fieldErrors});
}

/// @nodoc
class __$$ValidationExceptionImplCopyWithImpl<$Res>
    extends _$AppExceptionCopyWithImpl<$Res, _$ValidationExceptionImpl>
    implements _$$ValidationExceptionImplCopyWith<$Res> {
  __$$ValidationExceptionImplCopyWithImpl(_$ValidationExceptionImpl _value,
      $Res Function(_$ValidationExceptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fieldErrors = null,
  }) {
    return _then(_$ValidationExceptionImpl(
      null == fieldErrors
          ? _value._fieldErrors
          : fieldErrors // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
    ));
  }
}

/// @nodoc

class _$ValidationExceptionImpl implements ValidationException {
  const _$ValidationExceptionImpl(final Map<String, String> fieldErrors)
      : _fieldErrors = fieldErrors;

  final Map<String, String> _fieldErrors;
  @override
  Map<String, String> get fieldErrors {
    if (_fieldErrors is EqualUnmodifiableMapView) return _fieldErrors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_fieldErrors);
  }

  @override
  String toString() {
    return 'AppException.validation(fieldErrors: $fieldErrors)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ValidationExceptionImpl &&
            const DeepCollectionEquality()
                .equals(other._fieldErrors, _fieldErrors));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_fieldErrors));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ValidationExceptionImplCopyWith<_$ValidationExceptionImpl> get copyWith =>
      __$$ValidationExceptionImplCopyWithImpl<_$ValidationExceptionImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) network,
    required TResult Function(String? message) timeout,
    required TResult Function(String? message) unauthorized,
    required TResult Function(String reason) forbidden,
    required TResult Function(String? message) notFound,
    required TResult Function(Map<String, String> fieldErrors) validation,
    required TResult Function(String code, String message) businessRule,
    required TResult Function(String traceId, String? message) server,
    required TResult Function(String raw) unexpected,
  }) {
    return validation(fieldErrors);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? network,
    TResult? Function(String? message)? timeout,
    TResult? Function(String? message)? unauthorized,
    TResult? Function(String reason)? forbidden,
    TResult? Function(String? message)? notFound,
    TResult? Function(Map<String, String> fieldErrors)? validation,
    TResult? Function(String code, String message)? businessRule,
    TResult? Function(String traceId, String? message)? server,
    TResult? Function(String raw)? unexpected,
  }) {
    return validation?.call(fieldErrors);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? network,
    TResult Function(String? message)? timeout,
    TResult Function(String? message)? unauthorized,
    TResult Function(String reason)? forbidden,
    TResult Function(String? message)? notFound,
    TResult Function(Map<String, String> fieldErrors)? validation,
    TResult Function(String code, String message)? businessRule,
    TResult Function(String traceId, String? message)? server,
    TResult Function(String raw)? unexpected,
    required TResult orElse(),
  }) {
    if (validation != null) {
      return validation(fieldErrors);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkException value) network,
    required TResult Function(TimeoutException value) timeout,
    required TResult Function(UnauthorizedException value) unauthorized,
    required TResult Function(ForbiddenException value) forbidden,
    required TResult Function(NotFoundException value) notFound,
    required TResult Function(ValidationException value) validation,
    required TResult Function(BusinessRuleException value) businessRule,
    required TResult Function(ServerException value) server,
    required TResult Function(UnexpectedException value) unexpected,
  }) {
    return validation(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkException value)? network,
    TResult? Function(TimeoutException value)? timeout,
    TResult? Function(UnauthorizedException value)? unauthorized,
    TResult? Function(ForbiddenException value)? forbidden,
    TResult? Function(NotFoundException value)? notFound,
    TResult? Function(ValidationException value)? validation,
    TResult? Function(BusinessRuleException value)? businessRule,
    TResult? Function(ServerException value)? server,
    TResult? Function(UnexpectedException value)? unexpected,
  }) {
    return validation?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkException value)? network,
    TResult Function(TimeoutException value)? timeout,
    TResult Function(UnauthorizedException value)? unauthorized,
    TResult Function(ForbiddenException value)? forbidden,
    TResult Function(NotFoundException value)? notFound,
    TResult Function(ValidationException value)? validation,
    TResult Function(BusinessRuleException value)? businessRule,
    TResult Function(ServerException value)? server,
    TResult Function(UnexpectedException value)? unexpected,
    required TResult orElse(),
  }) {
    if (validation != null) {
      return validation(this);
    }
    return orElse();
  }
}

abstract class ValidationException implements AppException {
  const factory ValidationException(final Map<String, String> fieldErrors) =
      _$ValidationExceptionImpl;

  Map<String, String> get fieldErrors;
  @JsonKey(ignore: true)
  _$$ValidationExceptionImplCopyWith<_$ValidationExceptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$BusinessRuleExceptionImplCopyWith<$Res> {
  factory _$$BusinessRuleExceptionImplCopyWith(
          _$BusinessRuleExceptionImpl value,
          $Res Function(_$BusinessRuleExceptionImpl) then) =
      __$$BusinessRuleExceptionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String code, String message});
}

/// @nodoc
class __$$BusinessRuleExceptionImplCopyWithImpl<$Res>
    extends _$AppExceptionCopyWithImpl<$Res, _$BusinessRuleExceptionImpl>
    implements _$$BusinessRuleExceptionImplCopyWith<$Res> {
  __$$BusinessRuleExceptionImplCopyWithImpl(_$BusinessRuleExceptionImpl _value,
      $Res Function(_$BusinessRuleExceptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? message = null,
  }) {
    return _then(_$BusinessRuleExceptionImpl(
      null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$BusinessRuleExceptionImpl implements BusinessRuleException {
  const _$BusinessRuleExceptionImpl(this.code, this.message);

  @override
  final String code;
  @override
  final String message;

  @override
  String toString() {
    return 'AppException.businessRule(code: $code, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BusinessRuleExceptionImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BusinessRuleExceptionImplCopyWith<_$BusinessRuleExceptionImpl>
      get copyWith => __$$BusinessRuleExceptionImplCopyWithImpl<
          _$BusinessRuleExceptionImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) network,
    required TResult Function(String? message) timeout,
    required TResult Function(String? message) unauthorized,
    required TResult Function(String reason) forbidden,
    required TResult Function(String? message) notFound,
    required TResult Function(Map<String, String> fieldErrors) validation,
    required TResult Function(String code, String message) businessRule,
    required TResult Function(String traceId, String? message) server,
    required TResult Function(String raw) unexpected,
  }) {
    return businessRule(code, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? network,
    TResult? Function(String? message)? timeout,
    TResult? Function(String? message)? unauthorized,
    TResult? Function(String reason)? forbidden,
    TResult? Function(String? message)? notFound,
    TResult? Function(Map<String, String> fieldErrors)? validation,
    TResult? Function(String code, String message)? businessRule,
    TResult? Function(String traceId, String? message)? server,
    TResult? Function(String raw)? unexpected,
  }) {
    return businessRule?.call(code, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? network,
    TResult Function(String? message)? timeout,
    TResult Function(String? message)? unauthorized,
    TResult Function(String reason)? forbidden,
    TResult Function(String? message)? notFound,
    TResult Function(Map<String, String> fieldErrors)? validation,
    TResult Function(String code, String message)? businessRule,
    TResult Function(String traceId, String? message)? server,
    TResult Function(String raw)? unexpected,
    required TResult orElse(),
  }) {
    if (businessRule != null) {
      return businessRule(code, message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkException value) network,
    required TResult Function(TimeoutException value) timeout,
    required TResult Function(UnauthorizedException value) unauthorized,
    required TResult Function(ForbiddenException value) forbidden,
    required TResult Function(NotFoundException value) notFound,
    required TResult Function(ValidationException value) validation,
    required TResult Function(BusinessRuleException value) businessRule,
    required TResult Function(ServerException value) server,
    required TResult Function(UnexpectedException value) unexpected,
  }) {
    return businessRule(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkException value)? network,
    TResult? Function(TimeoutException value)? timeout,
    TResult? Function(UnauthorizedException value)? unauthorized,
    TResult? Function(ForbiddenException value)? forbidden,
    TResult? Function(NotFoundException value)? notFound,
    TResult? Function(ValidationException value)? validation,
    TResult? Function(BusinessRuleException value)? businessRule,
    TResult? Function(ServerException value)? server,
    TResult? Function(UnexpectedException value)? unexpected,
  }) {
    return businessRule?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkException value)? network,
    TResult Function(TimeoutException value)? timeout,
    TResult Function(UnauthorizedException value)? unauthorized,
    TResult Function(ForbiddenException value)? forbidden,
    TResult Function(NotFoundException value)? notFound,
    TResult Function(ValidationException value)? validation,
    TResult Function(BusinessRuleException value)? businessRule,
    TResult Function(ServerException value)? server,
    TResult Function(UnexpectedException value)? unexpected,
    required TResult orElse(),
  }) {
    if (businessRule != null) {
      return businessRule(this);
    }
    return orElse();
  }
}

abstract class BusinessRuleException implements AppException {
  const factory BusinessRuleException(final String code, final String message) =
      _$BusinessRuleExceptionImpl;

  String get code;
  String get message;
  @JsonKey(ignore: true)
  _$$BusinessRuleExceptionImplCopyWith<_$BusinessRuleExceptionImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ServerExceptionImplCopyWith<$Res> {
  factory _$$ServerExceptionImplCopyWith(_$ServerExceptionImpl value,
          $Res Function(_$ServerExceptionImpl) then) =
      __$$ServerExceptionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String traceId, String? message});
}

/// @nodoc
class __$$ServerExceptionImplCopyWithImpl<$Res>
    extends _$AppExceptionCopyWithImpl<$Res, _$ServerExceptionImpl>
    implements _$$ServerExceptionImplCopyWith<$Res> {
  __$$ServerExceptionImplCopyWithImpl(
      _$ServerExceptionImpl _value, $Res Function(_$ServerExceptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? traceId = null,
    Object? message = freezed,
  }) {
    return _then(_$ServerExceptionImpl(
      null == traceId
          ? _value.traceId
          : traceId // ignore: cast_nullable_to_non_nullable
              as String,
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$ServerExceptionImpl implements ServerException {
  const _$ServerExceptionImpl(this.traceId, [this.message]);

  @override
  final String traceId;
  @override
  final String? message;

  @override
  String toString() {
    return 'AppException.server(traceId: $traceId, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServerExceptionImpl &&
            (identical(other.traceId, traceId) || other.traceId == traceId) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, traceId, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ServerExceptionImplCopyWith<_$ServerExceptionImpl> get copyWith =>
      __$$ServerExceptionImplCopyWithImpl<_$ServerExceptionImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) network,
    required TResult Function(String? message) timeout,
    required TResult Function(String? message) unauthorized,
    required TResult Function(String reason) forbidden,
    required TResult Function(String? message) notFound,
    required TResult Function(Map<String, String> fieldErrors) validation,
    required TResult Function(String code, String message) businessRule,
    required TResult Function(String traceId, String? message) server,
    required TResult Function(String raw) unexpected,
  }) {
    return server(traceId, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? network,
    TResult? Function(String? message)? timeout,
    TResult? Function(String? message)? unauthorized,
    TResult? Function(String reason)? forbidden,
    TResult? Function(String? message)? notFound,
    TResult? Function(Map<String, String> fieldErrors)? validation,
    TResult? Function(String code, String message)? businessRule,
    TResult? Function(String traceId, String? message)? server,
    TResult? Function(String raw)? unexpected,
  }) {
    return server?.call(traceId, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? network,
    TResult Function(String? message)? timeout,
    TResult Function(String? message)? unauthorized,
    TResult Function(String reason)? forbidden,
    TResult Function(String? message)? notFound,
    TResult Function(Map<String, String> fieldErrors)? validation,
    TResult Function(String code, String message)? businessRule,
    TResult Function(String traceId, String? message)? server,
    TResult Function(String raw)? unexpected,
    required TResult orElse(),
  }) {
    if (server != null) {
      return server(traceId, message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkException value) network,
    required TResult Function(TimeoutException value) timeout,
    required TResult Function(UnauthorizedException value) unauthorized,
    required TResult Function(ForbiddenException value) forbidden,
    required TResult Function(NotFoundException value) notFound,
    required TResult Function(ValidationException value) validation,
    required TResult Function(BusinessRuleException value) businessRule,
    required TResult Function(ServerException value) server,
    required TResult Function(UnexpectedException value) unexpected,
  }) {
    return server(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkException value)? network,
    TResult? Function(TimeoutException value)? timeout,
    TResult? Function(UnauthorizedException value)? unauthorized,
    TResult? Function(ForbiddenException value)? forbidden,
    TResult? Function(NotFoundException value)? notFound,
    TResult? Function(ValidationException value)? validation,
    TResult? Function(BusinessRuleException value)? businessRule,
    TResult? Function(ServerException value)? server,
    TResult? Function(UnexpectedException value)? unexpected,
  }) {
    return server?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkException value)? network,
    TResult Function(TimeoutException value)? timeout,
    TResult Function(UnauthorizedException value)? unauthorized,
    TResult Function(ForbiddenException value)? forbidden,
    TResult Function(NotFoundException value)? notFound,
    TResult Function(ValidationException value)? validation,
    TResult Function(BusinessRuleException value)? businessRule,
    TResult Function(ServerException value)? server,
    TResult Function(UnexpectedException value)? unexpected,
    required TResult orElse(),
  }) {
    if (server != null) {
      return server(this);
    }
    return orElse();
  }
}

abstract class ServerException implements AppException {
  const factory ServerException(final String traceId, [final String? message]) =
      _$ServerExceptionImpl;

  String get traceId;
  String? get message;
  @JsonKey(ignore: true)
  _$$ServerExceptionImplCopyWith<_$ServerExceptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnexpectedExceptionImplCopyWith<$Res> {
  factory _$$UnexpectedExceptionImplCopyWith(_$UnexpectedExceptionImpl value,
          $Res Function(_$UnexpectedExceptionImpl) then) =
      __$$UnexpectedExceptionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String raw});
}

/// @nodoc
class __$$UnexpectedExceptionImplCopyWithImpl<$Res>
    extends _$AppExceptionCopyWithImpl<$Res, _$UnexpectedExceptionImpl>
    implements _$$UnexpectedExceptionImplCopyWith<$Res> {
  __$$UnexpectedExceptionImplCopyWithImpl(_$UnexpectedExceptionImpl _value,
      $Res Function(_$UnexpectedExceptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? raw = null,
  }) {
    return _then(_$UnexpectedExceptionImpl(
      null == raw
          ? _value.raw
          : raw // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$UnexpectedExceptionImpl implements UnexpectedException {
  const _$UnexpectedExceptionImpl(this.raw);

  @override
  final String raw;

  @override
  String toString() {
    return 'AppException.unexpected(raw: $raw)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnexpectedExceptionImpl &&
            (identical(other.raw, raw) || other.raw == raw));
  }

  @override
  int get hashCode => Object.hash(runtimeType, raw);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UnexpectedExceptionImplCopyWith<_$UnexpectedExceptionImpl> get copyWith =>
      __$$UnexpectedExceptionImplCopyWithImpl<_$UnexpectedExceptionImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) network,
    required TResult Function(String? message) timeout,
    required TResult Function(String? message) unauthorized,
    required TResult Function(String reason) forbidden,
    required TResult Function(String? message) notFound,
    required TResult Function(Map<String, String> fieldErrors) validation,
    required TResult Function(String code, String message) businessRule,
    required TResult Function(String traceId, String? message) server,
    required TResult Function(String raw) unexpected,
  }) {
    return unexpected(raw);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? network,
    TResult? Function(String? message)? timeout,
    TResult? Function(String? message)? unauthorized,
    TResult? Function(String reason)? forbidden,
    TResult? Function(String? message)? notFound,
    TResult? Function(Map<String, String> fieldErrors)? validation,
    TResult? Function(String code, String message)? businessRule,
    TResult? Function(String traceId, String? message)? server,
    TResult? Function(String raw)? unexpected,
  }) {
    return unexpected?.call(raw);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? network,
    TResult Function(String? message)? timeout,
    TResult Function(String? message)? unauthorized,
    TResult Function(String reason)? forbidden,
    TResult Function(String? message)? notFound,
    TResult Function(Map<String, String> fieldErrors)? validation,
    TResult Function(String code, String message)? businessRule,
    TResult Function(String traceId, String? message)? server,
    TResult Function(String raw)? unexpected,
    required TResult orElse(),
  }) {
    if (unexpected != null) {
      return unexpected(raw);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkException value) network,
    required TResult Function(TimeoutException value) timeout,
    required TResult Function(UnauthorizedException value) unauthorized,
    required TResult Function(ForbiddenException value) forbidden,
    required TResult Function(NotFoundException value) notFound,
    required TResult Function(ValidationException value) validation,
    required TResult Function(BusinessRuleException value) businessRule,
    required TResult Function(ServerException value) server,
    required TResult Function(UnexpectedException value) unexpected,
  }) {
    return unexpected(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkException value)? network,
    TResult? Function(TimeoutException value)? timeout,
    TResult? Function(UnauthorizedException value)? unauthorized,
    TResult? Function(ForbiddenException value)? forbidden,
    TResult? Function(NotFoundException value)? notFound,
    TResult? Function(ValidationException value)? validation,
    TResult? Function(BusinessRuleException value)? businessRule,
    TResult? Function(ServerException value)? server,
    TResult? Function(UnexpectedException value)? unexpected,
  }) {
    return unexpected?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkException value)? network,
    TResult Function(TimeoutException value)? timeout,
    TResult Function(UnauthorizedException value)? unauthorized,
    TResult Function(ForbiddenException value)? forbidden,
    TResult Function(NotFoundException value)? notFound,
    TResult Function(ValidationException value)? validation,
    TResult Function(BusinessRuleException value)? businessRule,
    TResult Function(ServerException value)? server,
    TResult Function(UnexpectedException value)? unexpected,
    required TResult orElse(),
  }) {
    if (unexpected != null) {
      return unexpected(this);
    }
    return orElse();
  }
}

abstract class UnexpectedException implements AppException {
  const factory UnexpectedException(final String raw) =
      _$UnexpectedExceptionImpl;

  String get raw;
  @JsonKey(ignore: true)
  _$$UnexpectedExceptionImplCopyWith<_$UnexpectedExceptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
