import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'exchange_rate.freezed.dart';

@freezed
abstract class ExchangeRate with _$ExchangeRate {
  const factory ExchangeRate({
    required Currency base,
    required Currency target,
    required double rate,
  }) = _ExchangeRate;
}
