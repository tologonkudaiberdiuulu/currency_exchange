import 'package:currency_exchange/core/utils/clock.dart';
import 'package:currency_exchange/shared/domain/entities/conversion_operation.dart';
import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ConvertCurrency {
  const ConvertCurrency(this._clock);

  final Clock _clock;

  static double convert(double amount, double rate) => amount * rate;

  ConversionOperation call({
    required Currency from,
    required Currency to,
    required double amount,
    required double rate,
  }) {
    return ConversionOperation(
      from: from,
      to: to,
      amount: amount,
      result: convert(amount, rate),
      rate: rate,
      date: _clock.now(),
    );
  }
}
