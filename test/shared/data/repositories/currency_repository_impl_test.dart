import 'package:currency_exchange/core/error/api_error_type.dart';
import 'package:currency_exchange/core/error/exceptions.dart';
import 'package:currency_exchange/core/error/failures.dart';
import 'package:currency_exchange/shared/data/models/rates_response_model.dart';
import 'package:currency_exchange/shared/data/repositories/currency_repository_impl.dart';
import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/mocks.dart';
import '../../../helpers/test_data.dart';

void main() {
  late MockCurrencyRemoteDataSource remote;
  late MockCurrencyLocalDataSource local;
  late CurrencyRepositoryImpl repository;

  setUpAll(() => registerFallbackValue(tResponseModel));

  setUp(() {
    remote = MockCurrencyRemoteDataSource();
    local = MockCurrencyLocalDataSource();
    repository = CurrencyRepositoryImpl(remote, local);
  });

  group('on success', () {
    test('returns the mapped snapshot and caches the response', () async {
      when(
        () => remote.getRates('USD'),
      ).thenAnswer((_) async => tResponseModel);
      when(() => local.cacheRates(any(), any())).thenAnswer((_) async {});

      final result = await repository.getRates(Currency.usd);

      expect(result.base, Currency.usd);
      expect(result.rateFor(Currency.kgs), 87.5);
      verify(() => local.cacheRates('USD', tResponseModel)).called(1);
    });
  });

  group('network error', () {
    test('falls back to cached rates when available', () async {
      when(() => remote.getRates('USD')).thenThrow(const NetworkException());
      when(
        () => local.getCachedRates('USD'),
      ).thenAnswer((_) async => tResponseModel);

      final result = await repository.getRates(Currency.usd);

      expect(result.rateFor(Currency.kgs), 87.5);
      verifyNever(() => local.cacheRates(any(), any()));
    });

    test('throws NetworkFailure when no cache exists', () async {
      when(() => remote.getRates('USD')).thenThrow(const NetworkException());
      when(() => local.getCachedRates('USD')).thenAnswer((_) async => null);

      expect(
        () => repository.getRates(Currency.usd),
        throwsA(isA<NetworkFailure>()),
      );
    });
  });

  group('server error', () {
    test('falls back to cache on quota-reached', () async {
      when(() => remote.getRates('USD')).thenThrow(
        const ServerException('quota', errorType: ApiErrorType.quotaReached),
      );
      when(
        () => local.getCachedRates('USD'),
      ).thenAnswer((_) async => tResponseModel);

      final result = await repository.getRates(Currency.usd);

      expect(result.rateFor(Currency.usd), 1);
    });

    test('surfaces ServerFailure for invalid-key (no fallback)', () async {
      when(() => remote.getRates('USD')).thenThrow(
        const ServerException('bad key', errorType: ApiErrorType.invalidKey),
      );

      expect(
        () => repository.getRates(Currency.usd),
        throwsA(isA<ServerFailure>()),
      );
      verifyNever(() => local.getCachedRates(any()));
    });
  });

  test('maps an empty cache + quota error to ServerFailure', () async {
    when(() => remote.getRates('USD')).thenThrow(
      const ServerException('quota', errorType: ApiErrorType.quotaReached),
    );
    when(() => local.getCachedRates('USD')).thenAnswer((_) async => null);

    expect(
      () => repository.getRates(Currency.usd),
      throwsA(isA<ServerFailure>()),
    );
  });

  test('uses a placeholder base when the model base is unknown', () async {
    const weird = RatesResponseModel(
      result: 'success',
      baseCode: 'USD',
      timeLastUpdateUnix: 1735000000,
      rates: {'USD': 1, 'KGS': 87.5},
    );
    when(() => remote.getRates('USD')).thenAnswer((_) async => weird);
    when(() => local.cacheRates(any(), any())).thenAnswer((_) async {});

    final result = await repository.getRates(Currency.usd);
    expect(result.base, Currency.usd);
  });
}
