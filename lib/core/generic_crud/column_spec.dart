class ColumnSpec<T> {
  final String label;
  final String Function(T item) getter;
  final bool numeric;

  const ColumnSpec(this.label, this.getter, {this.numeric = false});
}