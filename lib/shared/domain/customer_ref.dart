import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_ref.freezed.dart';
part 'customer_ref.g.dart';

@freezed
class CustomerRef with _$CustomerRef {
  const factory CustomerRef({
    required String id,
    required String name,
  }) = _CustomerRef;

  factory CustomerRef.fromJson(Map<String, dynamic> json) => _$CustomerRefFromJson(json);
}