import 'package:currency_exchange/shared/domain/entities/conversion_operation.dart';

abstract interface class HistoryRepository {
  Future<List<ConversionOperation>> getHistory();

  Future<void> saveOperation(ConversionOperation operation);

  Future<void> clearHistory();
}
