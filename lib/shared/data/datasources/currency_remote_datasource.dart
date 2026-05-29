import 'package:currency_exchange/core/constants/app_constants.dart';
import 'package:currency_exchange/core/error/exceptions.dart';
import 'package:currency_exchange/shared/data/models/rates_response_model.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

abstract interface class CurrencyRemoteDataSource {
  Future<RatesResponseModel> getRates(String baseCode);
}

@LazySingleton(as: CurrencyRemoteDataSource)
class CurrencyRemoteDataSourceImpl implements CurrencyRemoteDataSource {
  const CurrencyRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<RatesResponseModel> getRates(String baseCode) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        AppConstants.latestRatesPath(baseCode),
      );

      final data = response.data;
      if (data == null) {
        throw const ServerException('errors.server');
      }

      final model = RatesResponseModel.fromJson(data);
      if (!model.isSuccess) {
        throw const ServerException('errors.server');
      }
      return model;
    } on DioException catch (e) {
      final mapped = e.error;
      if (mapped is AppException) throw mapped;
      throw const ServerException('errors.server');
    }
  }
}
