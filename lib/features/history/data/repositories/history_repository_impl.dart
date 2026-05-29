import 'package:currency_exchange/core/error/exceptions.dart';
import 'package:currency_exchange/core/error/failures.dart';
import 'package:currency_exchange/features/history/data/datasources/history_local_datasource.dart';
import 'package:currency_exchange/features/history/data/models/conversion_operation_model.dart';
import 'package:currency_exchange/features/history/domain/repositories/history_repository.dart';
import 'package:currency_exchange/shared/domain/entities/conversion_operation.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: HistoryRepository)
class HistoryRepositoryImpl implements HistoryRepository {
  const HistoryRepositoryImpl(this._local);

  final HistoryLocalDataSource _local;

  @override
  Future<List<ConversionOperation>> getHistory() async {
    try {
      final models = await _local.getHistory();
      return models.map((m) => m.toEntity()).toList();
    } on CacheException catch (e) {
      throw CacheFailure(e.message);
    }
  }

  @override
  Future<void> saveOperation(ConversionOperation operation) async {
    try {
      await _local.saveOperation(
        ConversionOperationModel.fromEntity(operation),
      );
    } on CacheException catch (e) {
      throw CacheFailure(e.message);
    }
  }

  @override
  Future<void> clearHistory() async {
    try {
      await _local.clearHistory();
    } on CacheException catch (e) {
      throw CacheFailure(e.message);
    }
  }
}
