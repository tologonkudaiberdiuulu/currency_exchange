import 'dart:convert';

import 'package:currency_exchange/core/constants/app_constants.dart';
import 'package:currency_exchange/core/error/exceptions.dart';
import 'package:currency_exchange/features/history/data/models/conversion_operation_model.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class HistoryLocalDataSource {
  Future<List<ConversionOperationModel>> getHistory();
  Future<void> saveOperation(ConversionOperationModel operation);
  Future<void> clearHistory();
}

@LazySingleton(as: HistoryLocalDataSource)
class HistoryLocalDataSourceImpl implements HistoryLocalDataSource {
  const HistoryLocalDataSourceImpl(this._prefs);

  final SharedPreferences _prefs;

  @override
  Future<List<ConversionOperationModel>> getHistory() async {
    try {
      final raw = _prefs.getString(AppConstants.historyStorageKey);
      if (raw == null || raw.isEmpty) return [];

      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map(
            (e) => ConversionOperationModel.fromJson(e as Map<String, dynamic>),
          )
          .toList();
    } on Object {
      throw const CacheException();
    }
  }

  @override
  Future<void> saveOperation(ConversionOperationModel operation) async {
    try {
      final current = await getHistory();

      final updated = [
        operation,
        ...current,
      ].take(AppConstants.maxHistoryEntries).toList();

      await _persist(updated);
    } on CacheException {
      rethrow;
    } on Object {
      throw const CacheException();
    }
  }

  @override
  Future<void> clearHistory() async {
    try {
      await _prefs.remove(AppConstants.historyStorageKey);
    } on Object {
      throw const CacheException();
    }
  }

  Future<void> _persist(List<ConversionOperationModel> operations) async {
    final encoded = jsonEncode(operations.map((e) => e.toJson()).toList());
    await _prefs.setString(AppConstants.historyStorageKey, encoded);
  }
}
