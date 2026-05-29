import 'package:currency_exchange/core/error/failures.dart';
import 'package:currency_exchange/features/rates/domain/usecases/get_rates.dart';
import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../../../helpers/test_data.dart';

void main() {
  late MockCurrencyRepository repository;
  late GetRates useCase;

  setUpAll(() => registerFallbackValue(Currency.usd));

  setUp(() {
    repository = MockCurrencyRepository();
    useCase = GetRates(repository);
  });

  test('delegates to the repository and returns the snapshot', () async {
    when(() => repository.getRates(any())).thenAnswer((_) async => tSnapshot);

    final result = await useCase(Currency.usd);

    expect(result, tSnapshot);
    verify(() => repository.getRates(Currency.usd)).called(1);
  });

  test('propagates failures from the repository', () {
    when(() => repository.getRates(any())).thenThrow(const NetworkFailure());

    expect(() => useCase(Currency.usd), throwsA(isA<NetworkFailure>()));
  });
}
