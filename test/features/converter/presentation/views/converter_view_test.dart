import 'package:currency_exchange/features/converter/presentation/bloc/converter_bloc.dart';
import 'package:currency_exchange/features/converter/presentation/bloc/converter_state.dart';
import 'package:currency_exchange/features/converter/presentation/views/converter_view.dart';
import 'package:currency_exchange/shared/presentation/widgets/skeleton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/localized_pump.dart';
import '../../../../helpers/mocks.dart';
import '../../../../helpers/test_data.dart';

void main() {
  late MockConverterBloc bloc;

  setUp(() => bloc = MockConverterBloc());

  Future<void> pumpView(WidgetTester tester, ConverterState state) {
    when(() => bloc.state).thenReturn(state);
    return pumpLocalized(
      tester,
      BlocProvider<ConverterBloc>.value(
        value: bloc,
        child: const ConverterView(),
      ),
    );
  }

  testWidgets('shows the live converted result when ready', (tester) async {
    await pumpView(
      tester,
      ConverterState.initial().copyWith(
        status: ConverterStatus.ready,
        snapshot: tSnapshot,
        amountInput: '10',
      ),
    );
    await tester.pump();

    expect(find.text('875 KGS'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Convert & save'), findsOneWidget);
  });

  testWidgets('shows a skeleton while rates load', (tester) async {
    await pumpView(
      tester,
      ConverterState.initial().copyWith(status: ConverterStatus.loading),
    );
    expect(find.byType(Shimmer), findsOneWidget);
  });

  testWidgets('shows an error with retry when rates fail', (tester) async {
    await pumpView(
      tester,
      ConverterState.initial().copyWith(
        status: ConverterStatus.error,
        errorMessage: 'offline',
      ),
    );
    expect(find.text('offline'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Retry'), findsOneWidget);
  });
}
