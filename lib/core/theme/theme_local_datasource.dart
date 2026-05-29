import 'package:flutter/material.dart' show ThemeMode;
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class ThemeLocalDataSource {
  ThemeMode get themeMode;
  Future<void> saveThemeMode(ThemeMode mode);
}

@LazySingleton(as: ThemeLocalDataSource)
class ThemeLocalDataSourceImpl implements ThemeLocalDataSource {
  const ThemeLocalDataSourceImpl(this._prefs);

  final SharedPreferences _prefs;

  static const String _key = 'theme_mode';

  @override
  ThemeMode get themeMode => switch (_prefs.getString(_key)) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };

  @override
  Future<void> saveThemeMode(ThemeMode mode) =>
      _prefs.setString(_key, mode.name);
}
