import 'package:currency_exchange/shared/data/models/rates_response_model.dart';
import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fixture_reader.dart';

void main() {
  group('RatesResponseModel', () {
    test('parses the ExchangeRate-API success body', () {
      final model = RatesResponseModel.fromJson(
        jsonFixture('rates_success.json'),
      );

      expect(model.isSuccess, isTrue);
      expect(model.baseCode, 'USD');
      expect(model.timeLastUpdateUnix, 1735000000);
      expect(model.rates['KGS'], 87.5);
    });

    test('toEntity keeps only supported currencies and drops the rest', () {
      final model = RatesResponseModel.fromJson(
        jsonFixture('rates_success.json'),
      );

      final snapshot = model.toEntity();

      expect(snapshot.base, Currency.usd);
      final targets = snapshot.rates.map((r) => r.target).toSet();
      expect(targets, {Currency.usd, Currency.eur, Currency.rub, Currency.kgs});

      expect(snapshot.rates.length, 4);
      expect(snapshot.rateFor(Currency.kgs), 87.5);
    });

    test('toEntity converts the unix timestamp to a local DateTime', () {
      final model = RatesResponseModel.fromJson(
        jsonFixture('rates_success.json'),
      );

      final expected = DateTime.fromMillisecondsSinceEpoch(
        1735000000 * 1000,
        isUtc: true,
      ).toLocal();
      expect(model.toEntity().updatedAt, expected);
    });
  });
}
