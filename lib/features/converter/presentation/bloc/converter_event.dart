import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'converter_event.freezed.dart';

@freezed
sealed class ConverterEvent with _$ConverterEvent {
  const factory ConverterEvent.ratesRequested() = ConverterRatesRequested;

  const factory ConverterEvent.amountChanged(String amount) =
      ConverterAmountChanged;

  const factory ConverterEvent.fromChanged(Currency currency) =
      ConverterFromChanged;

  const factory ConverterEvent.toChanged(Currency currency) =
      ConverterToChanged;

  const factory ConverterEvent.swapped() = ConverterSwapped;

  const factory ConverterEvent.saved() = ConverterSaved;
}
