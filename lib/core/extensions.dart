import 'package:currency_exchange/core/localization/app_localizations.dart';
import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:flutter/widgets.dart';

typedef Translate = String Function(String key, [Map<String, Object?>? params]);

extension ContextL10n on BuildContext {
  String tr(String key, [Map<String, Object?>? params]) {
    final localizations = AppLocalizations.of(this);
    if (localizations == null) {
      debugPrint('Warning: AppLocalizations not found for key: $key');
      return key;
    }
    return localizations.translate(key, params);
  }

  String currencyName(Currency currency) =>
      tr('currency.${currency.code.toLowerCase()}');
}
