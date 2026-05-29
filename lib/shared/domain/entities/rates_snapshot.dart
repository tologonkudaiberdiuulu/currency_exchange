import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:currency_exchange/shared/domain/entities/exchange_rate.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'rates_snapshot.freezed.dart';

@freezed
abstract class RatesSnapshot with _$RatesSnapshot {
  const factory RatesSnapshot({
    required Currency base,
    required List<ExchangeRate> rates,
    required DateTime updatedAt,
  }) = _RatesSnapshot;

  const RatesSnapshot._();

  double? rateFor(Currency target) {
    for (final rate in rates) {
      if (rate.target == target) return rate.rate;
    }
    return null;
  }
}
