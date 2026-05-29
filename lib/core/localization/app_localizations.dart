import 'dart:convert' show json;
import 'dart:ui' as ui;

import 'package:currency_exchange/core/di/injection.dart';
import 'package:currency_exchange/core/localization/app_localizations_delegate.dart';
import 'package:currency_exchange/core/localization/data/datasources/locale_local_datasource.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/widgets.dart';

class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static const delegate = AppLocalizationsDelegate();

  static AppLocalizations? of(BuildContext context) =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  static List<String> get supportedCodes =>
      AppLocalizationEnum.values.map((e) => e.code).toList(growable: false);

  static String get deviceLanguageCode {
    final code = ui.PlatformDispatcher.instance.locale.languageCode;
    return supportedCodes.contains(code) ? code : AppLocalizationEnum.en.code;
  }

  final Map<String, String> _strings = {};

  Future<void> load() async {
    String? cached;
    if (getIt.isRegistered<LocaleLocalDataSource>()) {
      cached = getIt<LocaleLocalDataSource>().cachedTranslations(
        locale.languageCode,
      );
    }

    final raw = (cached != null && cached.isNotEmpty)
        ? cached
        : await rootBundle.loadString(
            'assets/i18n/app_${locale.languageCode}.json',
          );

    final map = json.decode(raw) as Map<String, dynamic>;
    _strings
      ..clear()
      ..addEntries(
        map.entries.map(
          (e) => MapEntry(e.key, e.value is String ? e.value as String : e.key),
        ),
      );
  }

  String translate(String key, [Map<String, Object?>? params]) {
    var value = _strings[key] ?? key;
    if (params != null) {
      params.forEach((k, v) => value = value.replaceAll('{$k}', '${v ?? ''}'));
    }
    return value;
  }
}

enum AppLocalizationEnum {
  en('en', 'English'),
  ru('ru', 'Русский'),
  ky('ky', 'Кыргызча');

  const AppLocalizationEnum(this.code, this.label);

  final String code;
  final String label;

  static AppLocalizationEnum fromCode(String? code) =>
      AppLocalizationEnum.values.firstWhere(
        (e) => e.code == code,
        orElse: () => AppLocalizationEnum.en,
      );
}
