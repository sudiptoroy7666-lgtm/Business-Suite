// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'patient_bill.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PatientBill _$PatientBillFromJson(Map<String, dynamic> json) {
  return _PatientBill.fromJson(json);
}

/// @nodoc
mixin _$PatientBill {
  String get id => throw _privateConstructorUsedError;
  String get patientName => throw _privateConstructorUsedError;
  String get medicalRecordNumber => throw _privateConstructorUsedError;
  String get wardType => throw _privateConstructorUsedError;
  String get procedureCode => throw _privateConstructorUsedError;
  String get procedureName => throw _privateConstructorUsedError;
  int get amountMinor => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  DateTime get billingDate => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get insuranceProvider => throw _privateConstructorUsedError;
  int get insuranceCoveragePercent => throw _privateConstructorUsedError;
  String get attendingDoctor => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PatientBillCopyWith<PatientBill> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PatientBillCopyWith<$Res> {
  factory $PatientBillCopyWith(
          PatientBill value, $Res Function(PatientBill) then) =
      _$PatientBillCopyWithImpl<$Res, PatientBill>;
  @useResult
  $Res call(
      {String id,
      String patientName,
      String medicalRecordNumber,
      String wardType,
      String procedureCode,
      String procedureName,
      int amountMinor,
      String currency,
      DateTime billingDate,
      String status,
      String insuranceProvider,
      int insuranceCoveragePercent,
      String attendingDoctor});
}

/// @nodoc
class _$PatientBillCopyWithImpl<$Res, $Val extends PatientBill>
    implements $PatientBillCopyWith<$Res> {
  _$PatientBillCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? patientName = null,
    Object? medicalRecordNumber = null,
    Object? wardType = null,
    Object? procedureCode = null,
    Object? procedureName = null,
    Object? amountMinor = null,
    Object? currency = null,
    Object? billingDate = null,
    Object? status = null,
    Object? insuranceProvider = null,
    Object? insuranceCoveragePercent = null,
    Object? attendingDoctor = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      patientName: null == patientName
          ? _value.patientName
          : patientName // ignore: cast_nullable_to_non_nullable
              as String,
      medicalRecordNumber: null == medicalRecordNumber
          ? _value.medicalRecordNumber
          : medicalRecordNumber // ignore: cast_nullable_to_non_nullable
              as String,
      wardType: null == wardType
          ? _value.wardType
          : wardType // ignore: cast_nullable_to_non_nullable
              as String,
      procedureCode: null == procedureCode
          ? _value.procedureCode
          : procedureCode // ignore: cast_nullable_to_non_nullable
              as String,
      procedureName: null == procedureName
          ? _value.procedureName
          : procedureName // ignore: cast_nullable_to_non_nullable
              as String,
      amountMinor: null == amountMinor
          ? _value.amountMinor
          : amountMinor // ignore: cast_nullable_to_non_nullable
              as int,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      billingDate: null == billingDate
          ? _value.billingDate
          : billingDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      insuranceProvider: null == insuranceProvider
          ? _value.insuranceProvider
          : insuranceProvider // ignore: cast_nullable_to_non_nullable
              as String,
      insuranceCoveragePercent: null == insuranceCoveragePercent
          ? _value.insuranceCoveragePercent
          : insuranceCoveragePercent // ignore: cast_nullable_to_non_nullable
              as int,
      attendingDoctor: null == attendingDoctor
          ? _value.attendingDoctor
          : attendingDoctor // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PatientBillImplCopyWith<$Res>
    implements $PatientBillCopyWith<$Res> {
  factory _$$PatientBillImplCopyWith(
          _$PatientBillImpl value, $Res Function(_$PatientBillImpl) then) =
      __$$PatientBillImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String patientName,
      String medicalRecordNumber,
      String wardType,
      String procedureCode,
      String procedureName,
      int amountMinor,
      String currency,
      DateTime billingDate,
      String status,
      String insuranceProvider,
      int insuranceCoveragePercent,
      String attendingDoctor});
}

/// @nodoc
class __$$PatientBillImplCopyWithImpl<$Res>
    extends _$PatientBillCopyWithImpl<$Res, _$PatientBillImpl>
    implements _$$PatientBillImplCopyWith<$Res> {
  __$$PatientBillImplCopyWithImpl(
      _$PatientBillImpl _value, $Res Function(_$PatientBillImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? patientName = null,
    Object? medicalRecordNumber = null,
    Object? wardType = null,
    Object? procedureCode = null,
    Object? procedureName = null,
    Object? amountMinor = null,
    Object? currency = null,
    Object? billingDate = null,
    Object? status = null,
    Object? insuranceProvider = null,
    Object? insuranceCoveragePercent = null,
    Object? attendingDoctor = null,
  }) {
    return _then(_$PatientBillImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      patientName: null == patientName
          ? _value.patientName
          : patientName // ignore: cast_nullable_to_non_nullable
              as String,
      medicalRecordNumber: null == medicalRecordNumber
          ? _value.medicalRecordNumber
          : medicalRecordNumber // ignore: cast_nullable_to_non_nullable
              as String,
      wardType: null == wardType
          ? _value.wardType
          : wardType // ignore: cast_nullable_to_non_nullable
              as String,
      procedureCode: null == procedureCode
          ? _value.procedureCode
          : procedureCode // ignore: cast_nullable_to_non_nullable
              as String,
      procedureName: null == procedureName
          ? _value.procedureName
          : procedureName // ignore: cast_nullable_to_non_nullable
              as String,
      amountMinor: null == amountMinor
          ? _value.amountMinor
          : amountMinor // ignore: cast_nullable_to_non_nullable
              as int,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      billingDate: null == billingDate
          ? _value.billingDate
          : billingDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      insuranceProvider: null == insuranceProvider
          ? _value.insuranceProvider
          : insuranceProvider // ignore: cast_nullable_to_non_nullable
              as String,
      insuranceCoveragePercent: null == insuranceCoveragePercent
          ? _value.insuranceCoveragePercent
          : insuranceCoveragePercent // ignore: cast_nullable_to_non_nullable
              as int,
      attendingDoctor: null == attendingDoctor
          ? _value.attendingDoctor
          : attendingDoctor // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PatientBillImpl implements _PatientBill {
  const _$PatientBillImpl(
      {required this.id,
      required this.patientName,
      required this.medicalRecordNumber,
      required this.wardType,
      required this.procedureCode,
      required this.procedureName,
      required this.amountMinor,
      this.currency = 'USD',
      required this.billingDate,
      required this.status,
      required this.insuranceProvider,
      required this.insuranceCoveragePercent,
      required this.attendingDoctor});

  factory _$PatientBillImpl.fromJson(Map<String, dynamic> json) =>
      _$$PatientBillImplFromJson(json);

  @override
  final String id;
  @override
  final String patientName;
  @override
  final String medicalRecordNumber;
  @override
  final String wardType;
  @override
  final String procedureCode;
  @override
  final String procedureName;
  @override
  final int amountMinor;
  @override
  @JsonKey()
  final String currency;
  @override
  final DateTime billingDate;
  @override
  final String status;
  @override
  final String insuranceProvider;
  @override
  final int insuranceCoveragePercent;
  @override
  final String attendingDoctor;

  @override
  String toString() {
    return 'PatientBill(id: $id, patientName: $patientName, medicalRecordNumber: $medicalRecordNumber, wardType: $wardType, procedureCode: $procedureCode, procedureName: $procedureName, amountMinor: $amountMinor, currency: $currency, billingDate: $billingDate, status: $status, insuranceProvider: $insuranceProvider, insuranceCoveragePercent: $insuranceCoveragePercent, attendingDoctor: $attendingDoctor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PatientBillImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.patientName, patientName) ||
                other.patientName == patientName) &&
            (identical(other.medicalRecordNumber, medicalRecordNumber) ||
                other.medicalRecordNumber == medicalRecordNumber) &&
            (identical(other.wardType, wardType) ||
                other.wardType == wardType) &&
            (identical(other.procedureCode, procedureCode) ||
                other.procedureCode == procedureCode) &&
            (identical(other.procedureName, procedureName) ||
                other.procedureName == procedureName) &&
            (identical(other.amountMinor, amountMinor) ||
                other.amountMinor == amountMinor) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.billingDate, billingDate) ||
                other.billingDate == billingDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.insuranceProvider, insuranceProvider) ||
                other.insuranceProvider == insuranceProvider) &&
            (identical(
                    other.insuranceCoveragePercent, insuranceCoveragePercent) ||
                other.insuranceCoveragePercent == insuranceCoveragePercent) &&
            (identical(other.attendingDoctor, attendingDoctor) ||
                other.attendingDoctor == attendingDoctor));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      patientName,
      medicalRecordNumber,
      wardType,
      procedureCode,
      procedureName,
      amountMinor,
      currency,
      billingDate,
      status,
      insuranceProvider,
      insuranceCoveragePercent,
      attendingDoctor);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PatientBillImplCopyWith<_$PatientBillImpl> get copyWith =>
      __$$PatientBillImplCopyWithImpl<_$PatientBillImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PatientBillImplToJson(
      this,
    );
  }
}

abstract class _PatientBill implements PatientBill {
  const factory _PatientBill(
      {required final String id,
      required final String patientName,
      required final String medicalRecordNumber,
      required final String wardType,
      required final String procedureCode,
      required final String procedureName,
      required final int amountMinor,
      final String currency,
      required final DateTime billingDate,
      required final String status,
      required final String insuranceProvider,
      required final int insuranceCoveragePercent,
      required final String attendingDoctor}) = _$PatientBillImpl;

  factory _PatientBill.fromJson(Map<String, dynamic> json) =
      _$PatientBillImpl.fromJson;

  @override
  String get id;
  @override
  String get patientName;
  @override
  String get medicalRecordNumber;
  @override
  String get wardType;
  @override
  String get procedureCode;
  @override
  String get procedureName;
  @override
  int get amountMinor;
  @override
  String get currency;
  @override
  DateTime get billingDate;
  @override
  String get status;
  @override
  String get insuranceProvider;
  @override
  int get insuranceCoveragePercent;
  @override
  String get attendingDoctor;
  @override
  @JsonKey(ignore: true)
  _$$PatientBillImplCopyWith<_$PatientBillImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
