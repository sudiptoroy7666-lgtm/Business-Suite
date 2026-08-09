enum FieldType { text, number, date, dropdown, boolean }

class FieldSpec<T> {
  final String key;
  final String label;
  final FieldType type;
  final String? Function(T item) getter;
  final void Function(T item, String value) setter;
  final bool required;

  const FieldSpec({
    required this.key,
    required this.label,
    required this.type,
    required this.getter,
    required this.setter,
    this.required = false,
  });
}