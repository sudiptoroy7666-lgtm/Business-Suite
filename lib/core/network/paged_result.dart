import 'package:freezed_annotation/freezed_annotation.dart';

part 'paged_result.freezed.dart';
part 'paged_result.g.dart';

@Freezed(genericArgumentFactories: true)
class PagedResult<T> with _$PagedResult<T> {
  const factory PagedResult({
    required List<T> items,
    required int page,
    required int pageSize,
    required int total,
    required bool hasMore,
  }) = _PagedResult<T>;

  factory PagedResult.fromJson(
      Map<String, dynamic> json,
      T Function(Object?) fromJsonT,
      ) => _$PagedResultFromJson(json, fromJsonT);
}

extension PagedResultX<T> on PagedResult<T> {
  PagedResult<T> append(PagedResult<T> next) {
    return copyWith(
      items: [...items, ...next.items],
      page: next.page,
      hasMore: next.hasMore,
    );
  }
}