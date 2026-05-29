import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class LocaleLocalDataSource {
  String? cachedTranslations(String languageCode);
  Future<void> cacheTranslations(String languageCode, String json);

  String? get selectedLanguageCode;
  Future<void> saveSelectedLanguageCode(String code);
}

@LazySingleton(as: LocaleLocalDataSource)
class LocaleLocalDataSourceImpl implements LocaleLocalDataSource {
  const LocaleLocalDataSourceImpl(this._prefs);

  final SharedPreferences _prefs;

  static const String _selectedKey = 'selected_locale';
  static const String _cachePrefix = 'translations_';

  String _cacheKey(String code) => '$_cachePrefix$code';

  @override
  String? cachedTranslations(String languageCode) =>
      _prefs.getString(_cacheKey(languageCode));

  @override
  Future<void> cacheTranslations(String languageCode, String json) =>
      _prefs.setString(_cacheKey(languageCode), json);

  @override
  String? get selectedLanguageCode => _prefs.getString(_selectedKey);

  @override
  Future<void> saveSelectedLanguageCode(String code) =>
      _prefs.setString(_selectedKey, code);
}
