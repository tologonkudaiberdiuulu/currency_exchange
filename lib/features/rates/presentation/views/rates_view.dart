import 'package:currency_exchange/core/extensions.dart';
import 'package:currency_exchange/core/utils/formatters.dart';
import 'package:currency_exchange/features/rates/presentation/bloc/rates_bloc.dart';
import 'package:currency_exchange/features/rates/presentation/bloc/rates_event.dart';
import 'package:currency_exchange/features/rates/presentation/bloc/rates_state.dart';
import 'package:currency_exchange/features/rates/presentation/widgets/rate_card.dart';
import 'package:currency_exchange/features/rates/presentation/widgets/rates_base_selector.dart';
import 'package:currency_exchange/shared/presentation/widgets/status_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RatesView extends StatelessWidget {
  const RatesView({super.key});

  Future<void> _refresh(BuildContext context) {
    final bloc = context.read<RatesBloc>()..add(const RatesEvent.refreshed());
    return bloc.stream.firstWhere(
      (s) => s is RatesLoaded || s is RatesError,
      orElse: () => bloc.state,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RatesBloc, RatesState>(
      builder: (context, state) {
        final updatedAt = state is RatesLoaded
            ? state.snapshot.updatedAt
            : null;

        return RefreshIndicator(
          onRefresh: () => _refresh(context),
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(child: _Header(updatedAt: updatedAt)),
              SliverToBoxAdapter(
                child: RatesBaseSelector(
                  base: state.base,
                  onSelected: (currency) => context.read<RatesBloc>().add(
                    RatesEvent.baseChanged(currency),
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 16)),
              _body(context, state),
              const SliverToBoxAdapter(child: SizedBox(height: 96)),
            ],
          ),
        );
      },
    );
  }

  Widget _body(BuildContext context, RatesState state) {
    switch (state) {
      case RatesInitial():
      case RatesLoading():
        return SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverList.separated(
            itemCount: 6,
            separatorBuilder: (_, _) => const SizedBox(height: 16),
            itemBuilder: (_, _) => const RateCardSkeleton(),
          ),
        );
      case RatesError(:final message):
        return SliverFillRemaining(
          hasScrollBody: false,
          child: StatusView(
            icon: Icons.wifi_off_rounded,
            title: context.tr('rates.error_title'),
            message: context.tr(message),
            danger: true,
            onRetry: () =>
                context.read<RatesBloc>().add(const RatesEvent.refreshed()),
          ),
        );
      case RatesLoaded(:final base, :final snapshot):
        final rates = snapshot.rates
            .where((r) => r.target != base)
            .toList(growable: false);
        if (rates.isEmpty) {
          return SliverFillRemaining(
            hasScrollBody: false,
            child: StatusView(
              icon: Icons.inbox_outlined,
              message: context.tr('rates.none_available'),
            ),
          );
        }
        return SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverList.separated(
            itemCount: rates.length,
            separatorBuilder: (_, _) => const SizedBox(height: 16),
            itemBuilder: (context, index) =>
                RateCard(rate: rates[index], base: base),
          ),
        );
    }
  }
}

class _Header extends StatelessWidget {
  const _Header({this.updatedAt});

  final DateTime? updatedAt;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr('rates.title'),
                  style: theme.textTheme.headlineMedium,
                ),
                Text(
                  updatedAt == null
                      ? context.tr('rates.live')
                      : context.tr('rates.last_updated', {
                          'date': Formatters.dateTime(updatedAt!),
                        }),
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHigh,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.update, color: scheme.primary),
          ),
        ],
      ),
    );
  }
}
