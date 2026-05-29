import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:flutter/material.dart';

class CurrencyFlag extends StatelessWidget {
  const CurrencyFlag({required this.currency, this.height = 24, super.key});

  final Currency currency;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: Image.asset(
        currency.flagAsset,
        height: height,
        fit: BoxFit.contain,
      ),
    );
  }
}
