import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:currency_exchange/shared/domain/entities/rates_snapshot.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'rates_state.freezed.dart';

@freezed
sealed class RatesState with _$RatesState {
  const factory RatesState.initial({@Default(Currency.usd) Currency base}) =
      RatesInitial;

  const factory RatesState.loading({required Currency base}) = RatesLoading;

  const factory RatesState.loaded({
    required Currency base,
    required RatesSnapshot snapshot,
  }) = RatesLoaded;

  const factory RatesState.error({
    required Currency base,
    required String message,
  }) = RatesError;
}
