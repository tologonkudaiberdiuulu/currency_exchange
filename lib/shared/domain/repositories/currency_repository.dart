import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:currency_exchange/shared/domain/entities/rates_snapshot.dart';

abstract interface class CurrencyRepository {
  Future<RatesSnapshot> getRates(Currency base);
}
