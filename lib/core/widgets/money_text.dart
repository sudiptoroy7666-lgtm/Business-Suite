import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MoneyText extends StatelessWidget {
  final int amountMinor;
  final String currency;

  const MoneyText({
    super.key,
    required this.amountMinor,
    required this.currency,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final amount = amountMinor / 100.0;
    final formatted = NumberFormat.currency(
      locale: 'en_US',
      symbol: '$currency ',
      decimalDigits: 2,
    ).format(amount);

    final isNegative = amountMinor < 0;
    return Text(
      formatted,
      style: TextStyle(
        color: isNegative ? cs.error : null,
        fontFamily: 'monospace',
      ),
    );
  }
}
