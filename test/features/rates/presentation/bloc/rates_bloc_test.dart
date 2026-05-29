import 'package:bloc_test/bloc_test.dart';
import 'package:currency_exchange/core/error/failures.dart';
import 'package:currency_exchange/features/rates/presentation/bloc/rates_bloc.dart';
import 'package:currency_exchange/features/rates/presentation/bloc/rates_event.dart';
import 'package:currency_exchange/features/rates/presentation/bloc/rates_state.dart';
import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../../../helpers/test_data.dart';

void main() {
  late MockGetRates getRates;

  setUpAll(() => registerFallbackValue(Currency.usd));

  setUp(() => getRates = MockGetRates());

  blocTest<RatesBloc, RatesState>(
    'emits [loading, loaded] when rates are fetched',
    build: () {
      when(() => getRates(any())).thenAnswer((_) async => tSnapshot);
      return RatesBloc(getRates);
    },
    act: (bloc) => bloc.add(const RatesEvent.loadRequested(base: Currency.usd)),
    expect: () => [
      const RatesState.loading(base: Currency.usd),
      RatesState.loaded(base: Currency.usd, snapshot: tSnapshot),
    ],
  );

  blocTest<RatesBloc, RatesState>(
    'emits [loading, error] on failure',
    build: () {
      when(() => getRates(any())).thenThrow(const NetworkFailure('offline'));
      return RatesBloc(getRates);
    },
    act: (bloc) => bloc.add(const RatesEvent.loadRequested(base: Currency.usd)),
    expect: () => [
      const RatesState.loading(base: Currency.usd),
      const RatesState.error(base: Currency.usd, message: 'errors.network'),
    ],
  );

  blocTest<RatesBloc, RatesState>(
    'baseChanged loads rates for the new base',
    build: () {
      when(() => getRates(any())).thenAnswer((_) async => tSnapshot);
      return RatesBloc(getRates);
    },
    act: (bloc) => bloc.add(const RatesEvent.baseChanged(Currency.eur)),
    expect: () => [
      const RatesState.loading(base: Currency.eur),
      RatesState.loaded(base: Currency.eur, snapshot: tSnapshot),
    ],
    verify: (_) => verify(() => getRates(Currency.eur)).called(1),
  );

  blocTest<RatesBloc, RatesState>(
    'refreshed reloads the current base',
    build: () {
      when(() => getRates(any())).thenAnswer((_) async => tSnapshot);
      return RatesBloc(getRates);
    },
    act: (bloc) => bloc.add(const RatesEvent.refreshed()),
    verify: (_) => verify(() => getRates(Currency.usd)).called(1),
  );
}
