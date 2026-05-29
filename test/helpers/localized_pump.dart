import 'dart:io';

import 'package:currency_exchange/core/di/injection.dart';
import 'package:currency_exchange/core/localization/app_localizations_setup.dart';
import 'package:currency_exchange/core/localization/data/datasources/locale_local_datasource.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _TestLocaleStorage implements LocaleLocalDataSource {
  _TestLocaleStorage(this._byCode);

  final Map<String, String> _byCode;

  @override
  String? cachedTranslations(String languageCode) => _byCode[languageCode];

  @override
  Future<void> cacheTranslations(String languageCode, String json) async =>
      _byCode[languageCode] = json;

  @override
  String? get selectedLanguageCode => 'en';

  @override
  Future<void> saveSelectedLanguageCode(String code) async {}
}

void _ensureLocalizationCache() {
  if (getIt.isRegistered<LocaleLocalDataSource>()) return;
  final en = File('assets/i18n/app_en.json').readAsStringSync();
  getIt.registerSingleton<LocaleLocalDataSource>(
    _TestLocaleStorage({'en': en}),
  );
}

Widget localizedApp(Widget child) {
  return MaterialApp(
    locale: const Locale('en'),
    supportedLocales: AppLocalizationsSetup.supportedLocales,
    localizationsDelegates: AppLocalizationsSetup.localizationsDelegates,
    home: Scaffold(body: child),
  );
}

Future<void> pumpLocalized(WidgetTester tester, Widget child) async {
  _ensureLocalizationCache();
  await tester.pumpWidget(localizedApp(child));
  await tester.pump();
  await tester.pump();
}
