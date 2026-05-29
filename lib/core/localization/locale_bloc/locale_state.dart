part of 'locale_bloc.dart';

@freezed
sealed class LocaleState with _$LocaleState {
  const factory LocaleState.loading() = LocaleLoading;

  const factory LocaleState.ready(Locale locale) = LocaleReady;
}
