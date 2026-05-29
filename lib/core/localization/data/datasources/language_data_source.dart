import 'dart:convert' show json;

import 'package:currency_exchange/core/localization/app_localizations.dart';
import 'package:currency_exchange/core/localization/data/models/language_model.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:injectable/injectable.dart';

@lazySingleton
class LanguageDataSource {
  const LanguageDataSource();

  Future<List<LanguageModel>> fetchLanguages() async {
    final languages = <LanguageModel>[];
    for (final language in AppLocalizationEnum.values) {
      final raw = await rootBundle.loadString(
        'assets/i18n/app_${language.code}.json',
      );
      languages.add(
        LanguageModel(
          code: language.code,
          localizations: json.decode(raw) as Map<String, dynamic>,
        ),
      );
    }
    return languages;
  }
}
