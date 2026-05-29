import 'package:currency_exchange/features/history/data/models/conversion_operation_model.dart';
import 'package:currency_exchange/shared/data/models/rates_response_model.dart';
import 'package:currency_exchange/shared/domain/entities/conversion_operation.dart';
import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:currency_exchange/shared/domain/entities/exchange_rate.dart';
import 'package:currency_exchange/shared/domain/entities/rates_snapshot.dart';

const tResponseModel = RatesResponseModel(
  result: 'success',
  baseCode: 'USD',
  timeLastUpdateUnix: 1735000000,
  rates: {'USD': 1, 'EUR': 0.92, 'RUB': 90.5, 'KGS': 87.5, 'JPY': 150.0},
);

final tDate = DateTime.utc(2025, 1, 1, 12);

final tSnapshot = RatesSnapshot(
  base: Currency.usd,
  rates: const [
    ExchangeRate(base: Currency.usd, target: Currency.usd, rate: 1),
    ExchangeRate(base: Currency.usd, target: Currency.eur, rate: 0.92),
    ExchangeRate(base: Currency.usd, target: Currency.rub, rate: 90.5),
    ExchangeRate(base: Currency.usd, target: Currency.kgs, rate: 87.5),
  ],
  updatedAt: DateTime.utc(2025, 1, 1),
);

final tOperation = ConversionOperation(
  from: Currency.usd,
  to: Currency.kgs,
  amount: 10,
  result: 875,
  rate: 87.5,
  date: tDate,
);

final tOperationModel = ConversionOperationModel(
  fromCode: 'USD',
  toCode: 'KGS',
  amount: 10,
  result: 875,
  rate: 87.5,
  date: tDate.toIso8601String(),
);
