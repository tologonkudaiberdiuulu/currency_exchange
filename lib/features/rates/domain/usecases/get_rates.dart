import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:currency_exchange/shared/domain/entities/rates_snapshot.dart';
import 'package:currency_exchange/shared/domain/repositories/currency_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetRates {
  const GetRates(this._repository);

  final CurrencyRepository _repository;

  Future<RatesSnapshot> call(Currency base) => _repository.getRates(base);
}
