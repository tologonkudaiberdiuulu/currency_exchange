import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'conversion_operation.freezed.dart';

@freezed
abstract class ConversionOperation with _$ConversionOperation {
  const factory ConversionOperation({
    required Currency from,
    required Currency to,
    required double amount,
    required double result,
    required double rate,
    required DateTime date,
  }) = _ConversionOperation;
}
