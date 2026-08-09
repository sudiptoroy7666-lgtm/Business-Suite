import 'package:flutter/material.dart';

import '../generic_crud/column_spec.dart';

class AppDataTable<T> extends StatelessWidget {
  final List<T> items;
  final List<ColumnSpec<T>> columns;
  final String Function(T item) rowKey;
  final void Function(T item)? onRowTap;
  final VoidCallback? onLoadMore;

  const AppDataTable({
    super.key,
    required this.items,
    required this.columns,
    required this.rowKey,
    this.onRowTap,
    this.onLoadMore,
  });

  @override
  Widget build(BuildContext context) {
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
                    columns: columns
                        .map((column) => DataColumn(label: Text(column.label)))
                        .toList(),
                    rows: items.map((item) {
                      return DataRow(
                        key: ValueKey(rowKey(item)),
                        onSelectChanged: onRowTap != null
                            ? (_) => onRowTap!(item)
                            : null,
                        cells: columns
                            .map(
                              (column) => DataCell(
                                Text(column.getter(item)),
                              ),
                            )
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
}
