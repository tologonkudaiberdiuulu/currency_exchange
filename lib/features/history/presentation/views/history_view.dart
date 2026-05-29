import 'package:currency_exchange/core/extensions.dart';
import 'package:currency_exchange/features/history/presentation/bloc/history_bloc.dart';
import 'package:currency_exchange/features/history/presentation/bloc/history_event.dart';
import 'package:currency_exchange/features/history/presentation/bloc/history_state.dart';
import 'package:currency_exchange/features/history/presentation/widgets/history_empty.dart';
import 'package:currency_exchange/features/history/presentation/widgets/history_tile.dart';
import 'package:currency_exchange/features/history/presentation/widgets/scrollable_fill.dart';
import 'package:currency_exchange/shared/presentation/widgets/skeleton.dart';
import 'package:currency_exchange/shared/presentation/widgets/status_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HistoryView extends StatelessWidget {
  const HistoryView({super.key});

  Future<void> _refresh(BuildContext context) {
    final bloc = context.read<HistoryBloc>()
      ..add(const HistoryEvent.loadRequested());
    return bloc.stream.firstWhere(
      (s) => s is! HistoryLoading,
      orElse: () => bloc.state,
    );
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => _refresh(context),
      child: BlocBuilder<HistoryBloc, HistoryState>(
        builder: (context, state) {
          return switch (state) {
            HistoryLoading() => ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 112),
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 8, bottom: 16),
                  child: Shimmer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SkeletonBox(width: 180, height: 28),
                        SizedBox(height: 8),
                        SkeletonBox(width: 240, height: 16),
                      ],
                    ),
                  ),
                ),
                for (var i = 0; i < 6; i++) ...[
                  const HistoryTileSkeleton(),
                  const SizedBox(height: 12),
                ],
              ],
            ),
            HistoryError(:final message) => ScrollableFill(
              child: StatusView(
                icon: Icons.cloud_off,
                title: context.tr('history.error_title'),
                message: context.tr(message),
                danger: true,
                onRetry: () => context.read<HistoryBloc>().add(
                  const HistoryEvent.loadRequested(),
                ),
              ),
            ),
            HistoryLoaded(:final operations) when operations.isEmpty =>
              const ScrollableFill(child: HistoryEmpty()),
            HistoryLoaded(:final operations) => ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 112),
              itemCount: operations.length + 1,
              separatorBuilder: (_, index) =>
                  SizedBox(height: index == 0 ? 0 : 12),
              itemBuilder: (context, index) {
                if (index == 0) return const _Header();
                final opIndex = index - 1;
                return HistoryTile(
                  operation: operations[opIndex],
                  highlighted: opIndex == 0,
                );
              },
            ),
          };
        },
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr('history.recent_activity'),
            style: theme.textTheme.headlineMedium,
          ),
          Text(
            context.tr('history.subtitle'),
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
