import 'dart:ui';

import 'package:currency_exchange/core/extensions.dart';
import 'package:currency_exchange/core/theme/app_theme.dart';
import 'package:currency_exchange/core/utils/formatters.dart';
import 'package:currency_exchange/features/converter/presentation/bloc/converter_bloc.dart';
import 'package:currency_exchange/features/converter/presentation/bloc/converter_event.dart';
import 'package:currency_exchange/features/converter/presentation/bloc/converter_state.dart';
import 'package:currency_exchange/features/converter/presentation/pages/converter_page.dart';
import 'package:currency_exchange/features/history/presentation/bloc/history_bloc.dart';
import 'package:currency_exchange/features/history/presentation/bloc/history_event.dart';
import 'package:currency_exchange/features/history/presentation/pages/history_page.dart';
import 'package:currency_exchange/features/rates/presentation/bloc/rates_bloc.dart';
import 'package:currency_exchange/features/rates/presentation/bloc/rates_event.dart';
import 'package:currency_exchange/features/rates/presentation/pages/rates_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;

  static const _pages = [RatesPage(), ConverterPage(), HistoryPage()];

  @override
  void initState() {
    super.initState();

    context.read<RatesBloc>().add(const RatesEvent.loadRequested());
    context.read<ConverterBloc>().add(const ConverterEvent.ratesRequested());
    context.read<HistoryBloc>().add(const HistoryEvent.loadRequested());
  }

  void _onTap(int index) {
    setState(() => _index = index);

    if (index == 2) {
      context.read<HistoryBloc>().add(const HistoryEvent.loadRequested());
    }
  }

  void _onConversionSaved(BuildContext context, ConverterState state) {
    final op = state.lastSaved!;
    context.read<HistoryBloc>().add(HistoryEvent.saveRequested(op));

    final palette = Theme.of(context).palette;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: palette.success,
          content: Row(
            children: [
              Icon(Icons.check_circle, color: palette.onSuccess, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  '${Formatters.amount(op.amount)} ${op.from.code}'
                  ' = ${Formatters.amount(op.result)} ${op.to.code}'
                  ' · ${context.tr('converter.saved_toast')}',
                  style: TextStyle(color: palette.onSuccess),
                ),
              ),
            ],
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<ConverterBloc, ConverterState>(
        listenWhen: (previous, current) =>
            current.lastSaved != null &&
            current.lastSaved != previous.lastSaved,
        listener: _onConversionSaved,
        child: IndexedStack(index: _index, children: _pages),
      ),
      extendBody: true,
      bottomNavigationBar: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: _onTap,
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.show_chart_outlined),
                selectedIcon: const Icon(Icons.show_chart),
                label: context.tr('nav.rates'),
              ),
              NavigationDestination(
                icon: const Icon(Icons.swap_horiz_outlined),
                selectedIcon: const Icon(Icons.swap_horiz),
                label: context.tr('nav.convert'),
              ),
              NavigationDestination(
                icon: const Icon(Icons.history_outlined),
                selectedIcon: const Icon(Icons.history),
                label: context.tr('nav.history'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
