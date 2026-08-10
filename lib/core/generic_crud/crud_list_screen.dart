import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../network/paged_result.dart';
import '../widgets/app_async_view.dart';
import '../widgets/app_data_table.dart';
import 'column_spec.dart';
import 'crud_list_vm.dart';

class CrudListScreen<T> extends ConsumerStatefulWidget {
  final AutoDisposeAsyncNotifierProvider<CrudListVM<T>, PagedResult<T>> provider;
  final List<ColumnSpec<T>> columns;
  final String Function(T item) rowKey;
  final void Function(T item)? onRowTap;
  final VoidCallback? onCreate;
  final bool searchable;
  final String title;

  const CrudListScreen({
    super.key,
    required this.provider,
    required this.columns,
    required this.rowKey,
    this.onRowTap,
    this.onCreate,
    this.searchable = true,
    required this.title,
  });

  @override
  ConsumerState<CrudListScreen<T>> createState() => _CrudListScreenState<T>();
}

class _CrudListScreenState<T> extends ConsumerState<CrudListScreen<T>> {
  final _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      ref.read(widget.provider.notifier).search(value.trim());
    });
  }

  Future<void> _handleRefresh() async {
    ref.invalidate(widget.provider);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(widget.provider);

    return Column(
      children: [
        if (widget.searchable)
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          _searchController.clear();
                          _onSearchChanged('');
                        },
                        icon: const Icon(Icons.clear),
                      )
                    : null,
              ),
              onChanged: _onSearchChanged,
              onSubmitted: _onSearchChanged,
            ),
          ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: _handleRefresh,
            child: AppAsyncView<PagedResult<T>>(
              value: state,
              onRetry: () => ref.invalidate(widget.provider),
              data: (page) {
                if (page.items.isEmpty) {
                  return const IllustratedEmptyState(
                    icon: Icons.inbox_outlined,
                    title: 'No records found',
                    message: 'Try adjusting your search or create a new record.',
                  );
                }

                return AppResponsiveDataView<T>(
                  items: page.items,
                  columns: widget.columns,
                  rowKey: widget.rowKey,
                  onRowTap: widget.onRowTap,
                  onLoadMore: page.hasMore && !state.isLoading
                      ? () => ref.read(widget.provider.notifier).loadMore()
                      : null,
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
