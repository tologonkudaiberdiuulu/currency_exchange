import 'package:bloc_test/bloc_test.dart';
import 'package:currency_exchange/core/error/failures.dart';
import 'package:currency_exchange/features/history/presentation/bloc/history_bloc.dart';
import 'package:currency_exchange/features/history/presentation/bloc/history_event.dart';
import 'package:currency_exchange/features/history/presentation/bloc/history_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../../../helpers/test_data.dart';

void main() {
  late MockGetHistory getHistory;
  late MockSaveOperation saveOperation;
  late MockClearHistory clearHistory;

  setUpAll(() => registerFallbackValue(tOperation));

  setUp(() {
    getHistory = MockGetHistory();
    saveOperation = MockSaveOperation();
    clearHistory = MockClearHistory();
  });

  HistoryBloc build() => HistoryBloc(getHistory, saveOperation, clearHistory);

  blocTest<HistoryBloc, HistoryState>(
    'emits [loading, loaded] with operations',
    build: () {
      when(() => getHistory()).thenAnswer((_) async => [tOperation]);
      return build();
    },
    act: (bloc) => bloc.add(const HistoryEvent.loadRequested()),
    expect: () => [
      const HistoryState.loading(),
      HistoryState.loaded([tOperation]),
    ],
  );

  blocTest<HistoryBloc, HistoryState>(
    'emits [loading, loaded([])] when empty',
    build: () {
      when(() => getHistory()).thenAnswer((_) async => []);
      return build();
    },
    act: (bloc) => bloc.add(const HistoryEvent.loadRequested()),
    expect: () => [
      const HistoryState.loading(),
      const HistoryState.loaded([]),
    ],
  );

  blocTest<HistoryBloc, HistoryState>(
    'emits [loading, error] on failure',
    build: () {
      when(() => getHistory()).thenThrow(const CacheFailure('boom'));
      return build();
    },
    act: (bloc) => bloc.add(const HistoryEvent.loadRequested()),
    expect: () => [
      const HistoryState.loading(),
      const HistoryState.error('errors.cache'),
    ],
  );

  blocTest<HistoryBloc, HistoryState>(
    'saveRequested persists then reloads the list',
    build: () {
      when(() => saveOperation(any())).thenAnswer((_) async {});
      when(() => getHistory()).thenAnswer((_) async => [tOperation]);
      return build();
    },
    act: (bloc) => bloc.add(HistoryEvent.saveRequested(tOperation)),
    expect: () => [
      const HistoryState.loading(),
      HistoryState.loaded([tOperation]),
    ],
    verify: (_) {
      verify(() => saveOperation(tOperation)).called(1);
      verify(() => getHistory()).called(1);
    },
  );

  blocTest<HistoryBloc, HistoryState>(
    'saveRequested emits error when persistence fails',
    build: () {
      when(() => saveOperation(any())).thenThrow(const CacheFailure('disk'));
      return build();
    },
    act: (bloc) => bloc.add(HistoryEvent.saveRequested(tOperation)),
    expect: () => [const HistoryState.error('errors.cache')],
    verify: (_) => verifyNever(() => getHistory()),
  );

  blocTest<HistoryBloc, HistoryState>(
    'cleared empties the history',
    build: () {
      when(() => clearHistory()).thenAnswer((_) async {});
      return build();
    },
    act: (bloc) => bloc.add(const HistoryEvent.cleared()),
    expect: () => [const HistoryState.loaded([])],
    verify: (_) => verify(() => clearHistory()).called(1),
  );
}
