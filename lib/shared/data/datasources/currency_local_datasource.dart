import 'dart:convert';

import 'package:currency_exchange/core/constants/app_constants.dart';
import 'package:currency_exchange/core/error/exceptions.dart';
import 'package:currency_exchange/shared/data/models/rates_response_model.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class CurrencyLocalDataSource {
  Future<void> cacheRates(String baseCode, RatesResponseModel model);
  Future<RatesResponseModel?> getCachedRates(String baseCode);
}

@LazySingleton(as: CurrencyLocalDataSource)
class CurrencyLocalDataSourceImpl implements CurrencyLocalDataSource {
  const CurrencyLocalDataSourceImpl(this._prefs);

  final SharedPreferences _prefs;

  String _keyFor(String baseCode) =>
      '${AppConstants.cachedRatesKeyPrefix}$baseCode';

  @override
  Future<void> cacheRates(String baseCode, RatesResponseModel model) async {
    try {
      await _prefs.setString(_keyFor(baseCode), jsonEncode(model.toJson()));
    } on Object {
      throw const CacheException();
    }
  }

  @override
  Future<RatesResponseModel?> getCachedRates(String baseCode) async {
    try {
      final raw = _prefs.getString(_keyFor(baseCode));
      if (raw == null || raw.isEmpty) return null;
      return RatesResponseModel.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
    } on Object {
      return null;
    }
  }
}
