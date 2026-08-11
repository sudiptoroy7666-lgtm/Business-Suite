// lib/core/widgets/money_text.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../app/theme.dart';

class MoneyText extends StatelessWidget {
  final int amountMinor;
  final String currency;
  final TextStyle? style;
  final bool compact;

  const MoneyText({
    super.key,
    required this.amountMinor,
    required this.currency,
    this.style,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final isNegative = amountMinor < 0;
    final amount = amountMinor / 100.0;

    final formatted = compact
        ? _compactFormat(amount)
        : NumberFormat.currency(
      locale: 'en_US',
      symbol: '$currency ',
      decimalDigits: 2,
    ).format(amount);

    return Text(
      formatted,
      style: (style ?? Theme.of(context).textTheme.bodyMedium)?.copyWith(
        color: isNegative ? AppTheme.error : null,
        fontFeatures: const [FontFeature.tabularFigures()],
        fontWeight: FontWeight.w600,
      ),
    );
  }

  String _compactFormat(double amount) {
    if (amount >= 1000000) {
      return '$currency ${(amount / 1000000).toStringAsFixed(1)}M';
    } else if (amount >= 1000) {
      return '$currency ${(amount / 1000).toStringAsFixed(1)}K';
    }
    return '$currency ${amount.toStringAsFixed(2)}';
  }
}