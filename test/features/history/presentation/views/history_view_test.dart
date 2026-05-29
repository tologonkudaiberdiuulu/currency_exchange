import 'package:currency_exchange/features/history/presentation/bloc/history_bloc.dart';
import 'package:currency_exchange/features/history/presentation/bloc/history_state.dart';
import 'package:currency_exchange/features/history/presentation/views/history_view.dart';
import 'package:currency_exchange/shared/presentation/widgets/skeleton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/localized_pump.dart';
import '../../../../helpers/mocks.dart';
import '../../../../helpers/test_data.dart';

void main() {
  late MockHistoryBloc bloc;

  setUp(() => bloc = MockHistoryBloc());

  Future<void> pumpView(WidgetTester tester, HistoryState state) {
    when(() => bloc.state).thenReturn(state);
    return pumpLocalized(
      tester,
      BlocProvider<HistoryBloc>.value(
        value: bloc,
        child: const HistoryView(),
      ),
    );
  }

  testWidgets('shows skeletons while loading', (tester) async {
    await pumpView(tester, const HistoryState.loading());
    expect(find.byType(Shimmer), findsWidgets);
  });

  testWidgets('shows an empty state when there is no history', (tester) async {
    await pumpView(tester, const HistoryState.loaded([]));
    expect(find.textContaining('No conversions yet'), findsOneWidget);
  });

  testWidgets('renders saved operations', (tester) async {
    await pumpView(tester, HistoryState.loaded([tOperation]));
    await tester.pump();

    expect(find.textContaining('10 USD'), findsOneWidget);
    expect(find.textContaining('875 KGS'), findsOneWidget);
  });

  testWidgets('shows an error with retry', (tester) async {
    await pumpView(tester, const HistoryState.error('boom'));
    expect(find.text('boom'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Retry'), findsOneWidget);
  });
}
