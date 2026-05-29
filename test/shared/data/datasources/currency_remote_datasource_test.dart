import 'package:currency_exchange/core/constants/app_constants.dart';
import 'package:currency_exchange/core/error/api_error_type.dart';
import 'package:currency_exchange/core/error/exceptions.dart';
import 'package:currency_exchange/core/network/error_interceptor.dart';
import 'package:currency_exchange/shared/data/datasources/currency_remote_datasource.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

import '../../../helpers/fixture_reader.dart';

void main() {
  late Dio dio;
  late DioAdapter dioAdapter;
  late CurrencyRemoteDataSourceImpl dataSource;

  final path = AppConstants.latestRatesPath('USD');

  setUp(() {
    dio = Dio(BaseOptions(baseUrl: AppConstants.exchangeApiBaseUrl))
      ..interceptors.add(ErrorInterceptor());
    dioAdapter = DioAdapter(dio: dio);
    dataSource = CurrencyRemoteDataSourceImpl(dio);
  });

  test('returns a parsed model on a successful response', () async {
    dioAdapter.onGet(
      path,
      (server) => server.reply(200, jsonFixture('rates_success.json')),
    );

    final model = await dataSource.getRates('USD');

    expect(model.isSuccess, isTrue);
    expect(model.rates['KGS'], 87.5);
  });

  test('throws ServerException with error-type on an API error body', () async {
    dioAdapter.onGet(
      path,
      (server) => server.reply(200, jsonFixture('rates_error.json')),
    );

    await expectLater(
      dataSource.getRates('USD'),
      throwsA(
        isA<ServerException>().having(
          (e) => e.errorType,
          'errorType',
          ApiErrorType.quotaReached,
        ),
      ),
    );
  });

  test('throws NetworkException on a connection error', () async {
    dioAdapter.onGet(
      path,
      (server) => server.throws(
        0,
        DioException(
          requestOptions: RequestOptions(path: path),
          type: DioExceptionType.connectionError,
        ),
      ),
    );

    await expectLater(
      dataSource.getRates('USD'),
      throwsA(isA<NetworkException>()),
    );
  });
}
