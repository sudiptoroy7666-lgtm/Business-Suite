import 'package:flutter/material.dart';

class StatusChip extends StatelessWidget {
  final String status;
  final Color? color;

  const StatusChip({
    super.key,
    required this.status,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final chipColor = color ?? _defaultColor(status);

    return Chip(
      label: Text(status.toUpperCase()),
      backgroundColor: chipColor.withValues(alpha: 0.15),
      side: BorderSide(color: chipColor.withValues(alpha: 0.3)),
      labelStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: chipColor,
      ),
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }

  static Color _defaultColor(String status) {
    final normalized = status.toLowerCase();
    if (normalized.contains('active') || normalized.contains('operational') || normalized.contains('paid') || normalized.contains('completed')) {
      return const Color(0xFF10B981);
    }
    if (normalized.contains('pending') || normalized.contains('new') || normalized.contains('contacted')) {
      return const Color(0xFFF59E0B);
    }
    if (normalized.contains('closed') || normalized.contains('rejected') || normalized.contains('terminated') || normalized.contains('cancelled')) {
      return const Color(0xFFEF4444);
    }
    if (normalized.contains('maintenance') || normalized.contains('on leave') || normalized.contains('insurance')) {
      return const Color(0xFF0EA5E9);
    }
    return const Color(0xFF64748B);
  }
}
