import 'package:currency_exchange/features/converter/domain/usecases/convert_currency.dart';
import 'package:currency_exchange/shared/domain/entities/conversion_operation.dart';
import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:currency_exchange/shared/domain/entities/rates_snapshot.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'converter_state.freezed.dart';

enum ConverterStatus { loading, ready, error }

@freezed
abstract class ConverterState with _$ConverterState {
  const factory ConverterState({
    required Currency from,
    required Currency to,
    required String amountInput,
    required ConverterStatus status,
    RatesSnapshot? snapshot,
    String? errorMessage,

    ConversionOperation? lastSaved,
  }) = _ConverterState;

  const ConverterState._();

  factory ConverterState.initial() => const ConverterState(
    from: Currency.usd,
    to: Currency.kgs,
    amountInput: '1',
    status: ConverterStatus.loading,
  );

  double? get amount => double.tryParse(amountInput.replaceAll(',', '.'));

  bool get hasValidAmount => amount != null && amount! > 0;

  String? get validationError {
    if (amountInput.isEmpty) return null;
    if (amount == null) return 'converter.invalid_number';
    if (amount! <= 0) return 'converter.amount_positive';
    return null;
  }

  double? get rate => snapshot?.rateFor(to);

  double? get result => (hasValidAmount && rate != null)
      ? ConvertCurrency.convert(amount!, rate!)
      : null;

  bool get canConvert => status == ConverterStatus.ready && result != null;
}
