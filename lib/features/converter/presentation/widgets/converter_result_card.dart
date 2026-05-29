import 'package:currency_exchange/core/extensions.dart';
import 'package:currency_exchange/core/theme/app_theme.dart';
import 'package:currency_exchange/core/utils/formatters.dart';
import 'package:currency_exchange/features/converter/presentation/bloc/converter_state.dart';
import 'package:currency_exchange/shared/presentation/widgets/skeleton.dart';
import 'package:flutter/material.dart';

class ConverterResultCard extends StatelessWidget {
  const ConverterResultCard({
    required this.state,
    required this.onRetry,
    super.key,
  });

  final ConverterState state;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final isError = state.status == ConverterStatus.error;

    return Container(
      decoration: BoxDecoration(
        color: isError ? scheme.errorContainer : scheme.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      padding: const EdgeInsets.all(24),
      child: switch (state.status) {
        ConverterStatus.loading => const _ResultSkeleton(),
        ConverterStatus.error => _ErrorContent(
          message: context.tr(
            state.errorMessage ?? 'converter.failed_to_load_rate',
          ),
          onRetry: onRetry,
        ),
        ConverterStatus.ready => _Result(state: state),
      },
    );
  }
}

class _ErrorContent extends StatelessWidget {
  const _ErrorContent({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Column(
      children: [
        Icon(Icons.error_outline, color: scheme.error, size: 40),
        const SizedBox(height: 12),
        Text(
          context.tr('converter.error_title'),
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium?.copyWith(
            color: scheme.onErrorContainer,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          message,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: scheme.onErrorContainer,
          ),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: onRetry,
          style: FilledButton.styleFrom(
            backgroundColor: scheme.error,
            foregroundColor: scheme.onError,
          ),
          icon: const Icon(Icons.refresh),
          label: Text(context.tr('common.retry')),
        ),
      ],
    );
  }
}

class _ResultSkeleton extends StatelessWidget {
  const _ResultSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Shimmer(
      child: SizedBox(
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SkeletonBox(width: 140, height: 14),
            SizedBox(height: 14),
            SkeletonBox(width: 200, height: 36),
            SizedBox(height: 14),
            SkeletonBox(width: 160, height: 20, radius: 9999),
          ],
        ),
      ),
    );
  }
}

class _Result extends StatelessWidget {
  const _Result({required this.state});

  final ConverterState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final onContainer = scheme.onPrimaryContainer;

    final resultText = state.result == null
        ? '—'
        : '${Formatters.amount(state.result!)} ${state.to.code}';

    return Column(
      children: [
        Text(
          context.tr('converter.estimated_amount'),
          style: theme.textTheme.labelLarge?.copyWith(
            color: onContainer.withValues(alpha: 0.8),
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          resultText,
          textAlign: TextAlign.center,
          style: theme.palette.currencyDisplay.copyWith(
            fontSize: 40,
            height: 1.1,
            color: onContainer,
          ),
        ),
        if (state.rate case final double rate) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: scheme.primary.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(9999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.info_outline, size: 16, color: onContainer),
                const SizedBox(width: 8),
                Text(
                  '1 ${state.from.code} = ${Formatters.rate(rate)} ${state.to.code}',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: onContainer,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
