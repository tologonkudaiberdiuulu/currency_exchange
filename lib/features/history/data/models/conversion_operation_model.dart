import 'package:currency_exchange/shared/domain/entities/conversion_operation.dart';
import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'conversion_operation_model.freezed.dart';
part 'conversion_operation_model.g.dart';

@freezed
abstract class ConversionOperationModel with _$ConversionOperationModel {
  const factory ConversionOperationModel({
    required String fromCode,
    required String toCode,
    required double amount,
    required double result,
    required double rate,
    required String date,
  }) = _ConversionOperationModel;

  const ConversionOperationModel._();

  factory ConversionOperationModel.fromJson(Map<String, dynamic> json) =>
      _$ConversionOperationModelFromJson(json);

  factory ConversionOperationModel.fromEntity(ConversionOperation operation) =>
      ConversionOperationModel(
        fromCode: operation.from.code,
        toCode: operation.to.code,
        amount: operation.amount,
        result: operation.result,
        rate: operation.rate,
        date: operation.date.toIso8601String(),
      );

  ConversionOperation toEntity() => ConversionOperation(
    from: Currency.fromCode(fromCode) ?? Currency.usd,
    to: Currency.fromCode(toCode) ?? Currency.usd,
    amount: amount,
    result: result,
    rate: rate,
    date: DateTime.tryParse(date) ?? DateTime.now(),
  );
}
