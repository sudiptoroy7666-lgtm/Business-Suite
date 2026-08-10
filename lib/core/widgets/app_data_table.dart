import 'package:flutter/material.dart';

import '../generic_crud/column_spec.dart';

class AppResponsiveDataView<T> extends StatelessWidget {
  final List<T> items;
  final List<ColumnSpec<T>> columns;
  final String Function(T item) rowKey;
  final void Function(T item)? onRowTap;
  final VoidCallback? onLoadMore;
  final Widget Function(BuildContext context, T item)? actions;

  const AppResponsiveDataView({
    super.key,
    required this.items,
    required this.columns,
    required this.rowKey,
    this.onRowTap,
    this.onLoadMore,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    if (isMobile) {
      return ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: onRowTap != null ? () => onRowTap!(item) : null,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ...columns.map((c) {
                      final cell = _buildCell(context, c, item);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 120,
                              child: Text(
                                '${c.label}:',
                                style: const TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ),
                            Expanded(child: cell),
                          ],
                        ),
                      );
                    }),
                    if (actions != null) ...[
                      const Divider(),
                      actions!(context, item),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      );
    }

    return Column(
      children: [
        Expanded(
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (onLoadMore == null) return false;
              if (notification.metrics.axis != Axis.vertical) return false;
              final pixels = notification.metrics.pixels;
              final maxScrollExtent = notification.metrics.maxScrollExtent;
              if (pixels >= maxScrollExtent - 200) {
                onLoadMore!();
              }
              return false;
            },
            child: Scrollbar(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SingleChildScrollView(
                  child: DataTable(
                    dataRowMaxHeight: 56,
                    columns: columns
                        .map((column) => DataColumn(
                              label: Text(column.label),
                            ))
                        .toList(),
                    rows: items.asMap().entries.map((entry) {
                      final index = entry.key;
                      final item = entry.value;
                      return DataRow.byIndex(
                        index: index,
                        color: WidgetStateProperty.resolveWith<Color?>(
                          (states) {
                            if (states.contains(WidgetState.hovered)) {
                              return Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.3);
                            }
                            return null;
                          },
                        ),
                        onSelectChanged: onRowTap != null
                            ? (_) => onRowTap!(item)
                            : null,
                        cells: columns
                            .map((column) => DataCell(
                                  _buildCell(context, column, item),
                                  onTap: onRowTap != null ? () => onRowTap!(item) : null,
                                ))
                            .toList(),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (onLoadMore != null)
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: OutlinedButton(
                onPressed: onLoadMore,
                child: const Text('Load more'),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildCell(BuildContext context, ColumnSpec<T> column, T item) {
    final text = column.getter(item);
    final isNumeric = column.numeric;
    final child = Text(text, textAlign: isNumeric ? TextAlign.right : TextAlign.left);
    if (isNumeric) {
      return DefaultTextStyle(
        style: DefaultTextStyle.of(context).style.copyWith(fontFamily: 'monospace'),
        child: child,
      );
    }
    return child;
  }
}
