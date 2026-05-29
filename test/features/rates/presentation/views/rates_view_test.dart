import 'package:currency_exchange/features/rates/presentation/bloc/rates_bloc.dart';
import 'package:currency_exchange/features/rates/presentation/bloc/rates_state.dart';
import 'package:currency_exchange/features/rates/presentation/views/rates_view.dart';
import 'package:currency_exchange/features/rates/presentation/widgets/rate_card.dart';
import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/localized_pump.dart';
import '../../../../helpers/mocks.dart';
import '../../../../helpers/test_data.dart';

void main() {
  late MockRatesBloc bloc;

  setUp(() => bloc = MockRatesBloc());

  Future<void> pumpView(WidgetTester tester, RatesState state) {
    when(() => bloc.state).thenReturn(state);
    return pumpLocalized(
      tester,
      BlocProvider<RatesBloc>.value(value: bloc, child: const RatesView()),
    );
  }

  testWidgets('shows skeletons while loading', (tester) async {
    await pumpView(tester, const RatesState.loading(base: Currency.usd));
    expect(find.byType(RateCardSkeleton), findsWidgets);
  });

  testWidgets('renders the rate list when loaded', (tester) async {
    await pumpView(
      tester,
      RatesState.loaded(base: Currency.usd, snapshot: tSnapshot),
    );
    await tester.pump();

    expect(find.widgetWithText(RateCard, 'KGS'), findsOneWidget);
    expect(find.widgetWithText(RateCard, 'EUR'), findsOneWidget);

    expect(find.text('US Dollar'), findsNothing);
  });

  testWidgets('shows an error with a retry button', (tester) async {
    await pumpView(
      tester,
      const RatesState.error(base: Currency.usd, message: 'offline'),
    );
    expect(find.text('offline'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Retry'), findsOneWidget);
  });
}
