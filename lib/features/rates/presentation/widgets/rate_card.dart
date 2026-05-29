import 'package:currency_exchange/core/extensions.dart';
import 'package:currency_exchange/core/theme/app_theme.dart';
import 'package:currency_exchange/core/utils/formatters.dart';
import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:currency_exchange/shared/domain/entities/exchange_rate.dart';
import 'package:currency_exchange/shared/presentation/widgets/currency_flag.dart';
import 'package:currency_exchange/shared/presentation/widgets/skeleton.dart';
import 'package:flutter/material.dart';

class RateCard extends StatelessWidget {
  const RateCard({required this.rate, required this.base, super.key});

  final ExchangeRate rate;
  final Currency base;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.4)),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CurrencyFlag(currency: rate.target, height: 40),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rate.target.code,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  context.currencyName(rate.target),
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                Formatters.rate(rate.rate),
                style: theme.palette.currencyDisplay.copyWith(
                  color: scheme.primary,
                ),
              ),
              Text(
                context.tr('rates.per_base', {'code': base.code}),
                style: theme.textTheme.labelLarge?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class RateCardSkeleton extends StatelessWidget {
  const RateCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Shimmer(
      child: Container(
        decoration: BoxDecoration(
          color: scheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: scheme.outlineVariant.withValues(alpha: 0.4),
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: const Row(
          children: [
            SkeletonBox(width: 40, height: 40, radius: 8),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SkeletonBox(width: 60, height: 18),
                  SizedBox(height: 8),
                  SkeletonBox(width: 110, height: 14),
                ],
              ),
            ),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SkeletonBox(width: 70, height: 18),
                SizedBox(height: 8),
                SkeletonBox(width: 40, height: 12),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
