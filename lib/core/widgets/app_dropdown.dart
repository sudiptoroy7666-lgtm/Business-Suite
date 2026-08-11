// lib/core/widgets/app_dropdown.dart
import 'package:flutter/material.dart';
import '../../app/theme.dart';

class AppDropdown<T> extends StatelessWidget {
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final void Function(T?)? onChanged;
  final String label;
  final String? hint;
  final Widget? prefixIcon;

  const AppDropdown({
    super.key,
    this.value,
    required this.items,
    this.onChanged,
    required this.label,
    this.hint,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<T>(
        value: value,
        items: items,
        onChanged: onChanged,
        isExpanded: true,
        icon: Icon(Icons.keyboard_arrow_down_rounded, color: isDark ? AppTheme.slate400 : AppTheme.slate500),
        style: TextStyle(
          color: isDark ? Colors.white : AppTheme.slate900,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
        dropdownColor: isDark ? AppTheme.slate800 : Colors.white,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          labelStyle: TextStyle(
            color: isDark ? AppTheme.slate400 : AppTheme.slate500,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          prefixIcon: prefixIcon != null
              ? IconTheme.merge(
            data: IconThemeData(color: isDark ? AppTheme.slate500 : AppTheme.slate400),
            child: prefixIcon!,
          )
              : null,
          filled: true,
          fillColor: isDark ? AppTheme.slate900 : Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: isDark ? AppTheme.slate800 : AppTheme.slate200, width: 1),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: isDark ? AppTheme.slate800 : AppTheme.slate200, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppTheme.primary, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppTheme.error, width: 1.5),
          ),
        ),
      ),
    );
  }
}