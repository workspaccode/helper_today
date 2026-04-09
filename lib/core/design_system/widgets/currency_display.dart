import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CurrencyDisplay extends StatelessWidget {
  const CurrencyDisplay({
    super.key,
    required this.amount,
    required this.currency,
    this.style,
    this.showSymbol = true,
  });

  final double amount;
  final String currency;
  final TextStyle? style;
  final bool showSymbol;

  @override
  Widget build(BuildContext context) {
    final formatted = _formatAmount();
    return Text(
      formatted,
      style: style ?? Theme.of(context).textTheme.titleMedium,
    );
  }

  String _formatAmount() {
    final formatter = NumberFormat('#,##0.##', 'en');
    final formattedAmount = formatter.format(amount);

    if (!showSymbol) return formattedAmount;

    return switch (currency.toUpperCase()) {
      'SAR' => 'ر.س $formattedAmount',
      'USD' => '\$$formattedAmount',
      'EUR' => '€$formattedAmount',
      'GBP' => '£$formattedAmount',
      'AED' => 'د.إ $formattedAmount',
      _ => '$currency $formattedAmount',
    };
  }
}
