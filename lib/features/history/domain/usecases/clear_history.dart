import 'package:currency_exchange/features/history/domain/repositories/history_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ClearHistory {
  const ClearHistory(this._repository);

  final HistoryRepository _repository;

  Future<void> call() => _repository.clearHistory();
}
