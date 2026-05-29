import 'package:currency_exchange/core/utils/clock.dart';
import 'package:currency_exchange/features/converter/domain/usecases/convert_currency.dart';
import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:flutter_test/flutter_test.dart';

class _FixedClock implements Clock {
  const _FixedClock(this._now);

  final DateTime _now;

  @override
  DateTime now() => _now;
}

void main() {
  final fixedTime = DateTime(2026, 5, 29, 12, 30, 45);
  final useCase = ConvertCurrency(_FixedClock(fixedTime));

  test('multiplies amount by rate and preserves currencies', () {
    final op = useCase(
      from: Currency.usd,
      to: Currency.kgs,
      amount: 10,
      rate: 87.5,
    );

    expect(op.from, Currency.usd);
    expect(op.to, Currency.kgs);
    expect(op.amount, 10);
    expect(op.rate, 87.5);
    expect(op.result, 875);
  });

  test('result matches the shared conversion formula', () {
    final op = useCase(
      from: Currency.eur,
      to: Currency.rub,
      amount: 3,
      rate: 99.99,
    );

    expect(op.result, ConvertCurrency.convert(3, 99.99));
  });

  test('stamps the operation with the injected clock time', () {
    final op = useCase(
      from: Currency.eur,
      to: Currency.rub,
      amount: 1,
      rate: 100,
    );

    expect(op.date, fixedTime);
  });
}
