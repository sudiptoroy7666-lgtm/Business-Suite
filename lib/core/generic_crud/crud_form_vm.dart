import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../network/api_exception.dart';
import '../network/api_result.dart';

abstract class CrudFormVM<T> extends AutoDisposeFamilyAsyncNotifier<T?, String> {
  T? get emptyItem => null;

  Future<Result<T, AppException>> fetchItem(String id);
  Future<Result<T, AppException>> saveItem(T item);

  @override
  Future<T?> build(String id) async {
    if (id.isEmpty) return emptyItem;

    final result = await fetchItem(id);

    return result.fold(
      (error) => throw error,
      (item) => item,
    );
  }

  Future<Result<T, AppException>> save(T item) async {
    final previous = state.valueOrNull;

    state = AsyncLoading<T?>().copyWithPrevious(state);

    final result = await saveItem(item);

    result.fold(
      (error) {
        state = AsyncData(previous);
      },
      (savedItem) {
        state = AsyncData(savedItem);
      },
    );

    return result;
  }
}
