import 'package:currency_exchange/shared/domain/entities/conversion_operation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'history_event.freezed.dart';

@freezed
sealed class HistoryEvent with _$HistoryEvent {
  const factory HistoryEvent.loadRequested() = HistoryLoadRequested;

  const factory HistoryEvent.saveRequested(ConversionOperation operation) =
      HistorySaveRequested;

  const factory HistoryEvent.cleared() = HistoryCleared;
}
