import 'package:flutter/material.dart';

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
    final major = amountMinor ~/ 100;
    final minor = (amountMinor % 100).abs().toString().padLeft(2, '0');

    return Text('$currency $major.$minor');
  }
}
