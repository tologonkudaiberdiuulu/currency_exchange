import 'package:currency_exchange/core/error/failures.dart';
import 'package:currency_exchange/features/history/domain/usecases/clear_history.dart';
import 'package:currency_exchange/features/history/domain/usecases/get_history.dart';
import 'package:currency_exchange/features/history/domain/usecases/save_operation.dart';
import 'package:currency_exchange/features/history/presentation/bloc/history_event.dart';
import 'package:currency_exchange/features/history/presentation/bloc/history_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  HistoryBloc(this._getHistory, this._saveOperation, this._clearHistory)
    : super(const HistoryState.loading()) {
    on<HistoryLoadRequested>(_onLoadRequested);
    on<HistorySaveRequested>(_onSaveRequested);
    on<HistoryCleared>(_onCleared);
  }

  final GetHistory _getHistory;
  final SaveOperation _saveOperation;
  final ClearHistory _clearHistory;

  Future<void> _onLoadRequested(
    HistoryLoadRequested event,
    Emitter<HistoryState> emit,
  ) => _reload(emit);

  Future<void> _onSaveRequested(
    HistorySaveRequested event,
    Emitter<HistoryState> emit,
  ) async {
    try {
      await _saveOperation(event.operation);
    } on Failure catch (f) {
      emit(HistoryState.error(f.l10nKey));
      return;
    }
    await _reload(emit);
  }

  Future<void> _reload(Emitter<HistoryState> emit) async {
    emit(const HistoryState.loading());
    try {
      final operations = await _getHistory();
      emit(HistoryState.loaded(operations));
    } on Failure catch (f) {
      emit(HistoryState.error(f.l10nKey));
    }
  }

  Future<void> _onCleared(
    HistoryCleared event,
    Emitter<HistoryState> emit,
  ) async {
    try {
      await _clearHistory();
      emit(const HistoryState.loaded([]));
    } on Failure catch (f) {
      emit(HistoryState.error(f.l10nKey));
    }
  }
}
