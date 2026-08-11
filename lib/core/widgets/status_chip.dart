// lib/core/widgets/status_chip.dart
import 'package:flutter/material.dart';
import '../../app/theme.dart';

class StatusChip extends StatelessWidget {
  final String status;
  final Color? color;
  final IconData? icon;

  const StatusChip({
    super.key,
    required this.status,
    this.color,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final chipColor = color ?? _defaultColor(status);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: chipColor.withOpacity(isDark ? 0.15 : 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: chipColor.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: chipColor),
            const SizedBox(width: 4),
          ],
          Text(
            status.toUpperCase(),
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: chipColor,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  static Color _defaultColor(String status) {
    final normalized = status.toLowerCase();
    if (normalized.contains('active') || normalized.contains('operational') || normalized.contains('paid') || normalized.contains('completed') || normalized.contains('approved') || normalized.contains('qualified')) {
      return AppTheme.success;
    }
    if (normalized.contains('pending') || normalized.contains('new') || normalized.contains('contacted') || normalized.contains('negotiating')) {
      return AppTheme.warning;
    }
    if (normalized.contains('closed') || normalized.contains('rejected') || normalized.contains('terminated') || normalized.contains('cancelled') || normalized.contains('expired')) {
      return AppTheme.error;
    }
    if (normalized.contains('maintenance') || normalized.contains('on leave') || normalized.contains('insurance')) {
      return AppTheme.info;
    }
    return AppTheme.slate500;
  }
}