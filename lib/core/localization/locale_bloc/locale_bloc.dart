import 'dart:convert' show json;
import 'dart:ui' show Locale;

import 'package:currency_exchange/core/localization/app_localizations.dart';
import 'package:currency_exchange/core/localization/data/datasources/language_data_source.dart';
import 'package:currency_exchange/core/localization/data/datasources/locale_local_datasource.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'locale_bloc.freezed.dart';
part 'locale_event.dart';
part 'locale_state.dart';

@lazySingleton
class LocaleBloc extends Bloc<LocaleEvent, LocaleState> {
  LocaleBloc(this._languages, this._storage)
    : super(const LocaleState.loading()) {
    on<LocaleStarted>(_onStarted);
    on<LocaleSelected>(_onSelected);
  }

  final LanguageDataSource _languages;
  final LocaleLocalDataSource _storage;

  Future<void> _onStarted(
    LocaleStarted event,
    Emitter<LocaleState> emit,
  ) async {
    try {
      final languages = await _languages.fetchLanguages();
      for (final language in languages) {
        await _storage.cacheTranslations(
          language.code,
          json.encode(language.localizations),
        );
      }
    } on Object catch (_) {}

    final code =
        _storage.selectedLanguageCode ?? AppLocalizations.deviceLanguageCode;
    emit(LocaleState.ready(Locale(code)));
  }

  Future<void> _onSelected(
    LocaleSelected event,
    Emitter<LocaleState> emit,
  ) async {
    await _storage.saveSelectedLanguageCode(event.language.code);
    emit(LocaleState.ready(Locale(event.language.code)));
  }
}
