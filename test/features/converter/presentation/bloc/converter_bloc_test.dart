import 'package:bloc_test/bloc_test.dart';
import 'package:currency_exchange/core/error/failures.dart';
import 'package:currency_exchange/core/utils/clock.dart';
import 'package:currency_exchange/features/converter/domain/usecases/convert_currency.dart';
import 'package:currency_exchange/features/converter/presentation/bloc/converter_bloc.dart';
import 'package:currency_exchange/features/converter/presentation/bloc/converter_event.dart';
import 'package:currency_exchange/features/converter/presentation/bloc/converter_state.dart';
import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../../../helpers/test_data.dart';

void main() {
  late MockGetRates getRates;
  const convertCurrency = ConvertCurrency(SystemClock());

  setUpAll(() => registerFallbackValue(Currency.usd));

  setUp(() => getRates = MockGetRates());

  ConverterBloc build() => ConverterBloc(getRates, convertCurrency);

  final readyState = ConverterState.initial().copyWith(
    status: ConverterStatus.ready,
    snapshot: tSnapshot,
  );

  blocTest<ConverterBloc, ConverterState>(
    'ratesRequested emits ready with the snapshot',
    build: () {
      when(() => getRates(any())).thenAnswer((_) async => tSnapshot);
      return build();
    },
    act: (bloc) => bloc.add(const ConverterEvent.ratesRequested()),

    expect: () => [ConverterState.initial(), readyState],
  );

  blocTest<ConverterBloc, ConverterState>(
    'ratesRequested emits error on failure',
    build: () {
      when(() => getRates(any())).thenThrow(const NetworkFailure('offline'));
      return build();
    },
    act: (bloc) => bloc.add(const ConverterEvent.ratesRequested()),
    expect: () => [
      ConverterState.initial(),
      ConverterState.initial().copyWith(
        status: ConverterStatus.error,
        errorMessage: 'errors.network',
      ),
    ],
  );

  blocTest<ConverterBloc, ConverterState>(
    'amountChanged recomputes the live result',
    build: build,
    seed: () => readyState,
    act: (bloc) => bloc.add(const ConverterEvent.amountChanged('10')),
    verify: (bloc) {
      expect(bloc.state.rate, 87.5);
      expect(bloc.state.result, 875);
      expect(bloc.state.canConvert, isTrue);
    },
  );

  blocTest<ConverterBloc, ConverterState>(
    'an invalid amount blocks conversion',
    build: build,
    seed: () => readyState,
    act: (bloc) => bloc.add(const ConverterEvent.amountChanged('0')),
    verify: (bloc) {
      expect(bloc.state.result, isNull);
      expect(bloc.state.canConvert, isFalse);
    },
  );

  blocTest<ConverterBloc, ConverterState>(
    'swapped exchanges currencies and refetches for the new base',
    build: () {
      when(() => getRates(any())).thenAnswer((_) async => tSnapshot);
      return build();
    },
    seed: () => readyState,
    act: (bloc) => bloc.add(const ConverterEvent.swapped()),
    verify: (bloc) {
      expect(bloc.state.from, Currency.kgs);
      expect(bloc.state.to, Currency.usd);
      verify(() => getRates(Currency.kgs)).called(1);
    },
  );

  blocTest<ConverterBloc, ConverterState>(
    'fromChanged switches the base and refetches',
    build: () {
      when(() => getRates(any())).thenAnswer((_) async => tSnapshot);
      return build();
    },
    seed: () => readyState,
    act: (bloc) => bloc.add(const ConverterEvent.fromChanged(Currency.eur)),
    verify: (bloc) {
      expect(bloc.state.from, Currency.eur);
      expect(bloc.state.to, Currency.kgs);
      verify(() => getRates(Currency.eur)).called(1);
    },
  );

  blocTest<ConverterBloc, ConverterState>(
    'fromChanged to the current target swaps the pair',
    build: () {
      when(() => getRates(any())).thenAnswer((_) async => tSnapshot);
      return build();
    },
    seed: () => readyState,
    act: (bloc) => bloc.add(const ConverterEvent.fromChanged(Currency.kgs)),
    verify: (bloc) {
      expect(bloc.state.from, Currency.kgs);
      expect(bloc.state.to, Currency.usd);
    },
  );

  blocTest<ConverterBloc, ConverterState>(
    'fromChanged to the same currency is ignored',
    build: build,
    seed: () => readyState,
    act: (bloc) => bloc.add(const ConverterEvent.fromChanged(Currency.usd)),
    expect: () => const <ConverterState>[],
    verify: (_) => verifyNever(() => getRates(any())),
  );

  blocTest<ConverterBloc, ConverterState>(
    'toChanged with a different target reuses the same snapshot',
    build: build,
    seed: () => readyState,
    act: (bloc) => bloc.add(const ConverterEvent.toChanged(Currency.eur)),
    verify: (bloc) {
      expect(bloc.state.to, Currency.eur);
      verifyNever(() => getRates(any()));
    },
  );

  blocTest<ConverterBloc, ConverterState>(
    'toChanged to the current base swaps and refetches',
    build: () {
      when(() => getRates(any())).thenAnswer((_) async => tSnapshot);
      return build();
    },
    seed: () => readyState,
    act: (bloc) => bloc.add(const ConverterEvent.toChanged(Currency.usd)),
    verify: (bloc) {
      expect(bloc.state.from, Currency.kgs);
      expect(bloc.state.to, Currency.usd);
      verify(() => getRates(Currency.kgs)).called(1);
    },
  );

  blocTest<ConverterBloc, ConverterState>(
    'saved computes the operation and exposes it via lastSaved',
    build: build,
    seed: () => readyState.copyWith(amountInput: '2'),
    act: (bloc) => bloc.add(const ConverterEvent.saved()),
    verify: (bloc) {
      expect(bloc.state.lastSaved, isNotNull);
      expect(bloc.state.lastSaved!.result, 175);
    },
  );

  blocTest<ConverterBloc, ConverterState>(
    'saved is a no-op when not convertible',
    build: build,
    seed: () => ConverterState.initial().copyWith(
      status: ConverterStatus.error,
    ),
    act: (bloc) => bloc.add(const ConverterEvent.saved()),
    expect: () => const <ConverterState>[],
  );
}
