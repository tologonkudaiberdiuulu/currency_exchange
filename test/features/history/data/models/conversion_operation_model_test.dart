import 'package:currency_exchange/features/history/data/models/conversion_operation_model.dart';
import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_data.dart';

void main() {
  group('ConversionOperationModel', () {
    test('fromEntity stores codes and ISO date', () {
      final model = ConversionOperationModel.fromEntity(tOperation);

      expect(model.fromCode, 'USD');
      expect(model.toCode, 'KGS');
      expect(model.amount, 10);
      expect(model.result, 875);
      expect(model.rate, 87.5);
      expect(model.date, tDate.toIso8601String());
    });

    test('toEntity restores the domain entity', () {
      final entity = tOperationModel.toEntity();

      expect(entity.from, Currency.usd);
      expect(entity.to, Currency.kgs);
      expect(entity.amount, 10);
      expect(entity.result, 875);
      expect(entity.date, tDate);
    });

    test('survives a JSON round-trip', () {
      final restored = ConversionOperationModel.fromJson(
        tOperationModel.toJson(),
      );
      expect(restored, tOperationModel);
    });

    test('entity -> model -> entity is lossless', () {
      final roundTripped = ConversionOperationModel.fromEntity(
        tOperation,
      ).toEntity();
      expect(roundTripped, tOperation);
    });
  });
}
