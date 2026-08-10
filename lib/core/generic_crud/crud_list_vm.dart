import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../network/api_exception.dart';
import '../network/api_result.dart';
import '../network/paged_result.dart';

abstract class CrudListVM<T> extends AutoDisposeAsyncNotifier<PagedResult<T>> {
  Future<Result<PagedResult<T>, AppException>> fetchPage(
    int page, {
    String? search,
  });

  @override
  Future<PagedResult<T>> build() async {
    final result = await fetchPage(1);
    return result.fold(
      (error) => throw error,
      (page) => page,
    );
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final result = await fetchPage(1);
      return result.fold(
        (error) => throw error,
        (page) => page,
      );
    });
  }

  Future<void> search(String query) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final result = await fetchPage(1, search: query);
      return result.fold(
        (error) => throw error,
        (page) => page,
      );
    });
  }

  Future<void> loadMore() async {
    final current = state.valueOrNull;
    if (current == null || !current.hasMore) return;

    state = AsyncLoading<PagedResult<T>>().copyWithPrevious(state);

    state = await AsyncValue.guard(() async {
      final result = await fetchPage(current.page + 1);
      return result.fold(
        (error) => throw error,
        (nextPage) => current.append(nextPage),
      );
    });
  }
}
