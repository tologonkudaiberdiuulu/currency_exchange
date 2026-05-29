import 'package:currency_exchange/core/extensions.dart';
import 'package:currency_exchange/core/theme/app_theme.dart';
import 'package:currency_exchange/features/converter/presentation/bloc/converter_bloc.dart';
import 'package:currency_exchange/features/converter/presentation/bloc/converter_event.dart';
import 'package:currency_exchange/features/converter/presentation/bloc/converter_state.dart';
import 'package:currency_exchange/features/converter/presentation/widgets/converter_result_card.dart';
import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:currency_exchange/shared/presentation/widgets/currency_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ConverterView extends StatefulWidget {
  const ConverterView({super.key});

  @override
  State<ConverterView> createState() => _ConverterViewState();
}

class _ConverterViewState extends State<ConverterView> {
  late final TextEditingController _amountController;

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController(
      text: context.read<ConverterBloc>().state.amountInput,
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return BlocBuilder<ConverterBloc, ConverterState>(
      builder: (context, state) {
        final bloc = context.read<ConverterBloc>();

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 112),
          children: [
            ConverterResultCard(
              state: state,
              onRetry: () => bloc.add(const ConverterEvent.ratesRequested()),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _amountController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                    ],
                    style: theme.palette.currencyDisplay,
                    decoration: InputDecoration(
                      labelText: context.tr('converter.amount_label'),
                      errorText: state.validationError == null
                          ? null
                          : context.tr(state.validationError!),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(left: 16, right: 8),
                        child: Text(
                          state.from.symbol,
                          style: theme.palette.currencyDisplay.copyWith(
                            color: scheme.primary,
                          ),
                        ),
                      ),
                      prefixIconConstraints: const BoxConstraints(
                        minWidth: 0,
                        minHeight: 0,
                      ),
                      suffixIcon: _amountController.text.isEmpty
                          ? null
                          : IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () {
                                _amountController.clear();
                                bloc.add(
                                  const ConverterEvent.amountChanged(''),
                                );
                              },
                            ),
                    ),
                    onChanged: (value) {
                      bloc.add(ConverterEvent.amountChanged(value));
                    },
                  ),
                  const SizedBox(height: 24),
                  _CurrencyPair(
                    from: state.from,
                    to: state.to,
                    onFromChanged: (c) =>
                        bloc.add(ConverterEvent.fromChanged(c)),
                    onToChanged: (c) => bloc.add(ConverterEvent.toChanged(c)),
                    onSwap: () => bloc.add(const ConverterEvent.swapped()),
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: state.canConvert
                        ? () => bloc.add(const ConverterEvent.saved())
                        : null,
                    icon: const Icon(Icons.analytics_outlined),
                    label: Text(context.tr('converter.convert_save')),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _CurrencyPair extends StatelessWidget {
  const _CurrencyPair({
    required this.from,
    required this.to,
    required this.onFromChanged,
    required this.onToChanged,
    required this.onSwap,
  });

  final Currency from;
  final Currency to;
  final ValueChanged<Currency> onFromChanged;
  final ValueChanged<Currency> onToChanged;
  final VoidCallback onSwap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Stack(
      alignment: Alignment.center,
      children: [
        Column(
          children: [
            CurrencyDropdown(
              label: 'From',
              value: from,
              onChanged: onFromChanged,
            ),
            const SizedBox(height: 16),
            CurrencyDropdown(label: 'To', value: to, onChanged: onToChanged),
          ],
        ),
        Positioned(
          right: 8,
          child: Material(
            color: scheme.secondaryContainer,
            shape: CircleBorder(
              side: BorderSide(color: scheme.surfaceContainerLow, width: 4),
            ),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onSwap,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Icon(
                  Icons.swap_vert,
                  color: scheme.onSecondaryContainer,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
