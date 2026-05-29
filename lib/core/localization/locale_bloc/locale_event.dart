part of 'locale_bloc.dart';

@freezed
sealed class LocaleEvent with _$LocaleEvent {
  const factory LocaleEvent.started() = LocaleStarted;

  const factory LocaleEvent.selected(AppLocalizationEnum language) =
      LocaleSelected;
}
