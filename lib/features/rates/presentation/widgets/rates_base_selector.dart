import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:currency_exchange/shared/presentation/widgets/currency_flag.dart';
import 'package:flutter/material.dart';

class RatesBaseSelector extends StatelessWidget {
  const RatesBaseSelector({
    required this.base,
    required this.onSelected,
    super.key,
  });

  final Currency base;
  final ValueChanged<Currency> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: Currency.values.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final currency = Currency.values[index];
          final selected = currency == base;
          return GestureDetector(
            onTap: () => onSelected(currency),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected ? scheme.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(9999),
                border: selected ? null : Border.all(color: scheme.outline),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CurrencyFlag(currency: currency, height: 18),
                  const SizedBox(width: 6),
                  Text(
                    currency.code,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: selected
                          ? scheme.onPrimary
                          : scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
