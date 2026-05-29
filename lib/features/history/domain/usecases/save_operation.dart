import 'package:currency_exchange/features/history/domain/repositories/history_repository.dart';
import 'package:currency_exchange/shared/domain/entities/conversion_operation.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SaveOperation {
  const SaveOperation(this._repository);

  final HistoryRepository _repository;

  Future<void> call(ConversionOperation operation) =>
      _repository.saveOperation(operation);
}
