import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'rates_event.freezed.dart';

@freezed
sealed class RatesEvent with _$RatesEvent {
  const factory RatesEvent.loadRequested({Currency? base}) = RatesLoadRequested;

  const factory RatesEvent.baseChanged(Currency base) = RatesBaseChanged;

  const factory RatesEvent.refreshed() = RatesRefreshed;
}
