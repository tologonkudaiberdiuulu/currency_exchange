import 'package:currency_exchange/core/error/failures.dart';
import 'package:currency_exchange/features/rates/domain/usecases/get_rates.dart';
import 'package:currency_exchange/features/rates/presentation/bloc/rates_event.dart';
import 'package:currency_exchange/features/rates/presentation/bloc/rates_state.dart';
import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class RatesBloc extends Bloc<RatesEvent, RatesState> {
  RatesBloc(this._getRates) : super(const RatesState.initial()) {
    on<RatesLoadRequested>(_onLoadRequested);
    on<RatesBaseChanged>(_onBaseChanged);
    on<RatesRefreshed>(_onRefreshed);
  }

  final GetRates _getRates;

  Future<void> _onLoadRequested(
    RatesLoadRequested event,
    Emitter<RatesState> emit,
  ) => _load(event.base ?? state.base, emit);

  Future<void> _onBaseChanged(
    RatesBaseChanged event,
    Emitter<RatesState> emit,
  ) => _load(event.base, emit);

  Future<void> _onRefreshed(RatesRefreshed event, Emitter<RatesState> emit) =>
      _load(state.base, emit);

  Future<void> _load(Currency base, Emitter<RatesState> emit) async {
    emit(RatesState.loading(base: base));
    try {
      final snapshot = await _getRates(base);
      emit(RatesState.loaded(base: base, snapshot: snapshot));
    } on Failure catch (f) {
      emit(RatesState.error(base: base, message: f.l10nKey));
    }
  }
}
