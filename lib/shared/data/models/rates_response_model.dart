import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:currency_exchange/shared/domain/entities/exchange_rate.dart';
import 'package:currency_exchange/shared/domain/entities/rates_snapshot.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'rates_response_model.freezed.dart';
part 'rates_response_model.g.dart';

@freezed
abstract class RatesResponseModel with _$RatesResponseModel {
  const factory RatesResponseModel({
    required String result,
    @JsonKey(name: 'base_code') required String baseCode,
    @JsonKey(name: 'time_last_update_unix') required int timeLastUpdateUnix,
    @JsonKey(name: 'conversion_rates') required Map<String, double> rates,
  }) = _RatesResponseModel;

  const RatesResponseModel._();

  factory RatesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RatesResponseModelFromJson(json);

  bool get isSuccess => result == 'success';

  RatesSnapshot toEntity() {
    final base = Currency.fromCode(baseCode) ?? Currency.usd;
    final exchangeRates = <ExchangeRate>[
      for (final currency in Currency.values)
        if (rates[currency.code] case final double rate)
          ExchangeRate(base: base, target: currency, rate: rate),
    ];

    return RatesSnapshot(
      base: base,
      rates: exchangeRates,
      updatedAt: DateTime.fromMillisecondsSinceEpoch(
        timeLastUpdateUnix * 1000,
        isUtc: true,
      ).toLocal(),
    );
  }
}
