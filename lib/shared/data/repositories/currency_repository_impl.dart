import 'package:currency_exchange/core/error/api_error_type.dart';
import 'package:currency_exchange/core/error/exceptions.dart';
import 'package:currency_exchange/core/error/failures.dart';
import 'package:currency_exchange/shared/data/datasources/currency_local_datasource.dart';
import 'package:currency_exchange/shared/data/datasources/currency_remote_datasource.dart';
import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:currency_exchange/shared/domain/entities/rates_snapshot.dart';
import 'package:currency_exchange/shared/domain/repositories/currency_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CurrencyRepository)
class CurrencyRepositoryImpl implements CurrencyRepository {
  const CurrencyRepositoryImpl(this._remote, this._local);

  final CurrencyRemoteDataSource _remote;
  final CurrencyLocalDataSource _local;

  @override
  Future<RatesSnapshot> getRates(Currency base) async {
    try {
      final model = await _remote.getRates(base.code);
      await _local.cacheRates(base.code, model);
      return model.toEntity();
    } on NetworkException catch (e) {
      return _fallbackOrThrow(base, NetworkFailure(e.message));
    } on ServerException catch (e) {
      if (e.errorType == ApiErrorType.quotaReached ||
          e.errorType == ApiErrorType.inactiveAccount) {
        return _fallbackOrThrow(base, ServerFailure(e.message, e.errorType));
      }
      throw ServerFailure(e.message, e.errorType);
    } on CacheException catch (e) {
      throw CacheFailure(e.message);
    }
  }

  Future<RatesSnapshot> _fallbackOrThrow(Currency base, Failure failure) async {
    final cached = await _local.getCachedRates(base.code);
    if (cached != null) return cached.toEntity();
    throw failure;
  }
}
