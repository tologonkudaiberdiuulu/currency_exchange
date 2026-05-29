import 'package:currency_exchange/core/localization/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class AppLocalizationsSetup {
  const AppLocalizationsSetup._();

  static const Iterable<Locale> supportedLocales = [
    Locale('en'),
    Locale('ru'),
    Locale('ky'),
  ];

  static const Iterable<LocalizationsDelegate<dynamic>> localizationsDelegates =
      [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ];

  static Locale localeResolutionCallback(
    Locale? locale,
    Iterable<Locale> supportedLocales,
  ) {
    for (final supported in supportedLocales) {
      if (supported.languageCode == locale?.languageCode) return supported;
    }
    return supportedLocales.first;
  }
}
