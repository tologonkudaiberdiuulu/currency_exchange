import 'package:currency_exchange/features/history/domain/repositories/history_repository.dart';
import 'package:currency_exchange/shared/domain/entities/conversion_operation.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetHistory {
  const GetHistory(this._repository);

  final HistoryRepository _repository;

  Future<List<ConversionOperation>> call() => _repository.getHistory();
}
