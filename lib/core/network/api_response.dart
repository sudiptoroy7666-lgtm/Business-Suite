import 'package:freezed_annotation/freezed_annotation.dart';
import 'paged_result.dart';

part 'api_response.freezed.dart';
part 'api_response.g.dart';

@freezed
class PagedMeta with _$PagedMeta {
  const factory PagedMeta({
    required int page,
    required int pageSize,
    required int total,
    required bool hasMore,
  }) = _PagedMeta;

  factory PagedMeta.fromJson(Map<String, dynamic> json) => _$PagedMetaFromJson(json);
}

@Freezed(genericArgumentFactories: true)
class ApiResponse<T> with _$ApiResponse<T> {
  const factory ApiResponse({
    required bool success,
    required T data,
    PagedMeta? meta,
  }) = _ApiResponse<T>;

  factory ApiResponse.fromJson(
      Map<String, dynamic> json,
      T Function(Object?) fromJsonT,
      ) => _$ApiResponseFromJson(json, fromJsonT);
}