import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../app/theme.dart';
import '../network/paged_result.dart';
import '../widgets/app_async_view.dart';
import '../widgets/app_button.dart';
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppTheme.slate950 : AppTheme.slate50,
      body: CustomScrollView(
        slivers: [
          // ─── App Bar (title + automatic back button) ───
          SliverAppBar(
            pinned: true,
            floating: false,
            backgroundColor: isDark ? AppTheme.slate950 : AppTheme.slate50,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            scrolledUnderElevation: 0,
            title: Text(
              widget.title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),
          ),

          // ─── Search Bar (own sliver → sizes itself, never overflows) ───
          if (widget.searchable)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: _PremiumSearchBar(
                  controller: _searchController,
                  onChanged: _onSearchChanged,
                ).animate().fadeIn(duration: 400.ms, delay: 100.ms).slideY(begin: 0.1),
              ),
            ),

          // ─── Content (unchanged) ───
          SliverFillRemaining(
            hasScrollBody: true,
            child: RefreshIndicator(
              onRefresh: _handleRefresh,
              color: AppTheme.primary,
              child: AppAsyncView<PagedResult<T>>(
                value: state,
                onRetry: () => ref.invalidate(widget.provider),
                data: (page) {
                  if (page.items.isEmpty) {
                    return _PremiumListEmptyState(onCreate: widget.onCreate);
                  }

                  return _PremiumListView<T>(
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
      ),
      floatingActionButton: widget.onCreate != null
          ? _PremiumFAB(onTap: widget.onCreate!)
          : null,
    );
  }
}

// ─── Premium Search Bar ───
class _PremiumSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const _PremiumSearchBar({
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: TextStyle(color: isDark ? Colors.white : AppTheme.slate900),
      decoration: InputDecoration(
        hintText: 'Search records...',
        hintStyle: TextStyle(color: AppTheme.slate400),
        prefixIcon: Icon(Icons.search_rounded, color: AppTheme.slate400),
        suffixIcon: controller.text.isNotEmpty
            ? IconButton(
          icon: const Icon(Icons.clear_rounded, size: 18),
          color: AppTheme.slate400,
          onPressed: () {
            controller.clear();
            onChanged('');
          },
        )
            : null,
        filled: true,
        fillColor: isDark ? AppTheme.slate900 : Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: isDark ? AppTheme.slate800 : AppTheme.slate200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: isDark ? AppTheme.slate800 : AppTheme.slate200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppTheme.primary, width: 2),
        ),
      ),
    );
  }
}

// ─── Premium Empty State ───
class _PremiumListEmptyState extends StatelessWidget {
  final VoidCallback? onCreate;

  const _PremiumListEmptyState({this.onCreate});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    AppTheme.primary.withOpacity(0.15),
                    AppTheme.accent.withOpacity(0.05),
                  ],
                ),
              ),
              child: Icon(
                Icons.search_off_rounded,
                size: 36,
                color: AppTheme.primary,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'No records found',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try adjusting your search or create a new record.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.slate500,
                height: 1.5,
              ),
            ),
            if (onCreate != null) ...[
              const SizedBox(height: 24),
              AppButton(
                text: 'Create New',
                icon: Icons.add_rounded,
                variant: AppButtonVariant.gradient,
                onPressed: onCreate,
              ),
            ],
          ],
        ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1, duration: 400.ms),
      ),
    );
  }
}

// ─── Premium List View (Adaptive) ───
class _PremiumListView<T> extends StatelessWidget {
  final List<T> items;
  final List<ColumnSpec<T>> columns;
  final String Function(T item) rowKey;
  final void Function(T item)? onRowTap;
  final VoidCallback? onLoadMore;

  const _PremiumListView({
    required this.items,
    required this.columns,
    required this.rowKey,
    this.onRowTap,
    this.onLoadMore,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    if (isMobile) {
      return ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 100), // Space for FAB
        itemCount: items.length + (onLoadMore != null ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == items.length) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: AppButton(
                  text: 'Load More',
                  variant: AppButtonVariant.outlined,
                  size: AppButtonSize.sm,
                  onPressed: onLoadMore,
                ),
              ),
            );
          }

          final item = items[index];
          return _PremiumListItem<T>(
            item: item,
            columns: columns,
            onTap: onRowTap != null ? () => onRowTap!(item) : null,
          ).animate(delay: (index * 30).ms).fadeIn(duration: 300.ms).slideX(begin: -0.05);
        },
      );
    }

    // Desktop / Tablet Table View
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Column(
        children: [
          // Table Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.dark ? AppTheme.slate900 : Colors.white,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              border: Border(
                bottom: BorderSide(color: AppTheme.slate200, width: 1),
              ),
            ),
            child: Row(
              children: columns.map((col) {
                return Expanded(
                  flex: col.numeric ? 1 : 2,
                  child: Text(
                    col.label.toUpperCase(),
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppTheme.slate500,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          // Table Body
          Expanded(
            child: ListView.builder(
              itemCount: items.length + (onLoadMore != null ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == items.length) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Center(
                      child: AppButton(
                        text: 'Load More',
                        variant: AppButtonVariant.outlined,
                        size: AppButtonSize.sm,
                        onPressed: onLoadMore,
                      ),
                    ),
                  );
                }
                final item = items[index];
                return _PremiumTableRow<T>(
                  item: item,
                  columns: columns,
                  onTap: onRowTap != null ? () => onRowTap!(item) : null,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Mobile List Item ───
class _PremiumListItem<T> extends StatelessWidget {
  final T item;
  final List<ColumnSpec<T>> columns;
  final VoidCallback? onTap;

  const _PremiumListItem({
    required this.item,
    required this.columns,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryValue = columns.isNotEmpty ? columns.first.getter(item) : '';
    final secondaryValue = columns.length > 1 ? columns[1].getter(item) : '';

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppTheme.slate900 : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isDark ? AppTheme.slate800 : AppTheme.slate200),
          boxShadow: AppShadows.sm,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      gradient: AppTheme.primaryGradient,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        primaryValue.isNotEmpty ? primaryValue[0].toUpperCase() : '?',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          primaryValue,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          secondaryValue,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.slate500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded, color: AppTheme.slate400),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Desktop Table Row ───
class _PremiumTableRow<T> extends StatelessWidget {
  final T item;
  final List<ColumnSpec<T>> columns;
  final VoidCallback? onTap;

  const _PremiumTableRow({
    required this.item,
    required this.columns,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        hoverColor: AppTheme.primary.withOpacity(0.04),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: isDark ? AppTheme.slate900 : Colors.white,
            border: Border(
              bottom: BorderSide(color: isDark ? AppTheme.slate800 : AppTheme.slate100),
            ),
          ),
          child: Row(
            children: columns.map((col) {
              final text = col.getter(item);
              return Expanded(
                flex: col.numeric ? 1 : 2,
                child: Text(
                  text,
                  textAlign: col.numeric ? TextAlign.right : TextAlign.left,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontFeatures: col.numeric ? const [FontFeature.tabularFigures()] : null,
                    fontWeight: FontWeight.w500,
                    color: isDark ? AppTheme.slate300 : AppTheme.slate700,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

// ─── Premium Floating Action Button ───
class _PremiumFAB extends StatelessWidget {
  final VoidCallback onTap;

  const _PremiumFAB({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppShadows.glow(AppTheme.primary),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.add_rounded, color: Colors.white, size: 24),
                const SizedBox(width: 8),
                const Text(
                  'Create',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.2, duration: 400.ms, curve: Curves.easeOutCubic);
  }
}