// lib/core/widgets/app_button.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../app/theme.dart';

enum AppButtonVariant { filled, tonal, outlined, text, gradient, danger }
enum AppButtonSize { sm, md, lg }

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final IconData? icon;
  final bool fullWidth;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.variant = AppButtonVariant.filled,
    this.size = AppButtonSize.md,
    this.icon,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    final disabled = onPressed == null || isLoading;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Widget child;
    if (isLoading) {
      child = SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            variant == AppButtonVariant.outlined || variant == AppButtonVariant.text
                ? AppTheme.primary
                : Colors.white,
          ),
        ),
      );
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

    Widget button;
    switch (variant) {
      case AppButtonVariant.gradient:
        button = Container(
          decoration: BoxDecoration(
            gradient: disabled ? null : AppTheme.primaryGradient,
            borderRadius: BorderRadius.circular(12),
            boxShadow: disabled ? [] : AppShadows.glow(AppTheme.primary),
            color: disabled ? (isDark ? AppTheme.slate800 : AppTheme.slate200) : null,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: disabled ? null : onPressed,
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: _padding,
                child: DefaultTextStyle(
                  style: TextStyle(
                    color: disabled ? AppTheme.slate400 : Colors.white,
                    fontSize: _fontSize,
                    fontWeight: FontWeight.w600,
                  ),
                  child: child,
                ),
              ),
            ),
          ),
        );
      case AppButtonVariant.filled:
        button = FilledButton(
          onPressed: disabled ? null : onPressed,
          child: child,
        );
      case AppButtonVariant.tonal:
        button = FilledButton.tonal(
          onPressed: disabled ? null : onPressed,
          child: child,
        );
      case AppButtonVariant.outlined:
        button = OutlinedButton(
          onPressed: disabled ? null : onPressed,
          child: child,
        );
      case AppButtonVariant.text:
        button = TextButton(
          onPressed: disabled ? null : onPressed,
          child: child,
        );
      case AppButtonVariant.danger:
        button = FilledButton(
          onPressed: disabled ? null : onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: AppTheme.error,
            foregroundColor: Colors.white,
          ),
          child: child,
        );
    }

    return fullWidth ? SizedBox(width: double.infinity, child: button) : button;
  }

  double get _fontSize {
    return switch (size) {
      AppButtonSize.sm => 13,
      AppButtonSize.md => 15,
      AppButtonSize.lg => 16,
    };
  }

  double get _iconSize {
    return switch (size) {
      AppButtonSize.sm => 16,
      AppButtonSize.md => 18,
      AppButtonSize.lg => 20,
    };
  }

  EdgeInsets get _padding {
    return switch (size) {
      AppButtonSize.sm => const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      AppButtonSize.md => const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      AppButtonSize.lg => const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
    };
  }
}