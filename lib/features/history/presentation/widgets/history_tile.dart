import 'package:currency_exchange/core/extensions.dart';
import 'package:currency_exchange/core/theme/app_theme.dart';
import 'package:currency_exchange/core/utils/formatters.dart';
import 'package:currency_exchange/shared/domain/entities/conversion_operation.dart';
import 'package:currency_exchange/shared/presentation/widgets/skeleton.dart';
import 'package:flutter/material.dart';

class HistoryTile extends StatelessWidget {
  const HistoryTile({
    required this.operation,
    this.highlighted = false,
    super.key,
  });

  final ConversionOperation operation;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final mono = theme.palette.currencyDisplay.copyWith(
      fontSize: 18,
      color: scheme.onSurface,
    );

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: highlighted
            ? scheme.surfaceContainer
            : scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: highlighted
            ? Border(left: BorderSide(color: scheme.primary, width: 4))
            : null,
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Text(
                        '${Formatters.amount(operation.amount)} ${operation.from.code}',
                        style: mono,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Icon(
                          Icons.arrow_forward,
                          size: 18,
                          color: scheme.primary,
                        ),
                      ),
                      Text(
                        '${Formatters.amount(operation.result)} ${operation.to.code}',
                        style: mono,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                Formatters.relative(operation.date, context.tr),
                style: theme.textTheme.labelLarge?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Divider(color: scheme.outlineVariant.withValues(alpha: 0.4)),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.sync_alt, size: 16, color: scheme.secondary),
              const SizedBox(width: 6),
              Text(
                '${context.tr('history.rate_prefix')}: 1 ${operation.from.code}'
                ' = ${Formatters.rate(operation.rate)} ${operation.to.code}',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: scheme.secondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class HistoryTileSkeleton extends StatelessWidget {
  const HistoryTileSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Shimmer(
      child: Container(
        decoration: BoxDecoration(
          color: scheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                SkeletonBox(width: 160, height: 18),
                SkeletonBox(width: 56, height: 14),
              ],
            ),
            const SizedBox(height: 12),
            Divider(color: scheme.outlineVariant.withValues(alpha: 0.4)),
            const SizedBox(height: 8),
            const SkeletonBox(width: 180, height: 14),
          ],
        ),
      ),
    );
  }
}
