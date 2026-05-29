import 'package:currency_exchange/shared/domain/entities/conversion_operation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'history_state.freezed.dart';

@freezed
sealed class HistoryState with _$HistoryState {
  const factory HistoryState.loading() = HistoryLoading;

  const factory HistoryState.loaded(List<ConversionOperation> operations) =
      HistoryLoaded;

  const factory HistoryState.error(String message) = HistoryError;
}
