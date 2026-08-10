import 'package:flutter/material.dart';

enum AppButtonVariant { filled, tonal, outlined, text }
enum AppButtonSize { sm, md, lg }

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final IconData? icon;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.variant = AppButtonVariant.filled,
    this.size = AppButtonSize.md,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final disabled = onPressed == null || isLoading;

    Widget child;
    if (isLoading) {
      child = const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2));
    } else if (icon != null) {
      child = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: _iconSize),
          const SizedBox(width: 8),
          Text(text),
        ],
      );
    } else {
      child = Text(text);
    }

    final button = switch (variant) {
      AppButtonVariant.filled => FilledButton(
          onPressed: disabled ? null : onPressed,
          child: child,
        ),
      AppButtonVariant.tonal => FilledButton.tonal(
          onPressed: disabled ? null : onPressed,
          child: child,
        ),
      AppButtonVariant.outlined => OutlinedButton(
          onPressed: disabled ? null : onPressed,
          child: child,
        ),
      AppButtonVariant.text => TextButton(
          onPressed: disabled ? null : onPressed,
          child: child,
        ),
    };

    return switch (size) {
      AppButtonSize.sm => _pad(button, const EdgeInsets.symmetric(horizontal: 16, vertical: 10)),
      AppButtonSize.md => _pad(button, const EdgeInsets.symmetric(horizontal: 24, vertical: 14)),
      AppButtonSize.lg => _pad(button, const EdgeInsets.symmetric(horizontal: 32, vertical: 18)),
    };
  }

  double get _iconSize {
    return switch (size) {
      AppButtonSize.sm => 16,
      AppButtonSize.md => 20,
      AppButtonSize.lg => 24,
    };
  }

  Widget _pad(Widget child, EdgeInsets padding) {
    return Padding(padding: padding, child: child);
  }
}
