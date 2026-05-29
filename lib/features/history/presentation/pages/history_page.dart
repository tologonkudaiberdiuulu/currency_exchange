import 'package:currency_exchange/core/extensions.dart';
import 'package:currency_exchange/features/history/presentation/bloc/history_bloc.dart';
import 'package:currency_exchange/features/history/presentation/bloc/history_event.dart';
import 'package:currency_exchange/features/history/presentation/bloc/history_state.dart';
import 'package:currency_exchange/features/history/presentation/views/history_view.dart';
import 'package:currency_exchange/features/history/presentation/widgets/clear_history_dialog.dart';
import 'package:currency_exchange/shared/presentation/widgets/brand_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  Future<void> _confirmClear(BuildContext context) async {
    final bloc = context.read<HistoryBloc>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => const ClearHistoryDialog(),
    );
    if (confirmed ?? false) bloc.add(const HistoryEvent.cleared());
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: BrandAppBar(
        actions: [
          BlocBuilder<HistoryBloc, HistoryState>(
            builder: (context, state) {
              final hasItems =
                  state is HistoryLoaded && state.operations.isNotEmpty;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: TextButton.icon(
                  onPressed: hasItems ? () => _confirmClear(context) : null,
                  icon: const Icon(Icons.delete_sweep_outlined, size: 16),
                  label: Text(context.tr('history.clear_all')),
                  style: TextButton.styleFrom(foregroundColor: scheme.error),
                ),
              );
            },
          ),
        ],
      ),
      body: const HistoryView(),
    );
  }
}
