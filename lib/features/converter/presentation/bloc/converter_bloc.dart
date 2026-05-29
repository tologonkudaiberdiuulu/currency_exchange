import 'package:currency_exchange/core/error/failures.dart';
import 'package:currency_exchange/features/converter/domain/usecases/convert_currency.dart';
import 'package:currency_exchange/features/converter/presentation/bloc/converter_event.dart';
import 'package:currency_exchange/features/converter/presentation/bloc/converter_state.dart';
import 'package:currency_exchange/features/rates/domain/usecases/get_rates.dart';
import 'package:currency_exchange/shared/domain/entities/currency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ConverterBloc extends Bloc<ConverterEvent, ConverterState> {
  ConverterBloc(this._getRates, this._convertCurrency)
    : super(ConverterState.initial()) {
    on<ConverterRatesRequested>((event, emit) => _loadRates(state.from, emit));
    on<ConverterAmountChanged>(_onAmountChanged);
    on<ConverterFromChanged>(_onFromChanged);
    on<ConverterToChanged>(_onToChanged);
    on<ConverterSwapped>(_onSwapped);
    on<ConverterSaved>(_onSaved);
  }

  final GetRates _getRates;
  final ConvertCurrency _convertCurrency;

  Future<void> _loadRates(Currency base, Emitter<ConverterState> emit) async {
    emit(state.copyWith(status: ConverterStatus.loading, errorMessage: null));
    try {
      final snapshot = await _getRates(base);

      if (base != state.from) return;
      emit(state.copyWith(status: ConverterStatus.ready, snapshot: snapshot));
    } on Failure catch (f) {
      if (base != state.from) return;
      emit(
        state.copyWith(status: ConverterStatus.error, errorMessage: f.l10nKey),
      );
    }
  }

  void _onAmountChanged(
    ConverterAmountChanged event,
    Emitter<ConverterState> emit,
  ) {
    emit(state.copyWith(amountInput: event.amount));
  }

  Future<void> _onFromChanged(
    ConverterFromChanged event,
    Emitter<ConverterState> emit,
  ) async {
    if (event.currency == state.from) return;

    final nextTo = event.currency == state.to ? state.from : state.to;
    emit(state.copyWith(from: event.currency, to: nextTo, snapshot: null));
    await _loadRates(event.currency, emit);
  }

  Future<void> _onToChanged(
    ConverterToChanged event,
    Emitter<ConverterState> emit,
  ) async {
    if (event.currency == state.to) return;
    if (event.currency == state.from) {
      emit(state.copyWith(from: state.to, to: event.currency, snapshot: null));
      await _loadRates(state.from, emit);
    } else {
      emit(state.copyWith(to: event.currency));
    }
  }

  Future<void> _onSwapped(
    ConverterSwapped event,
    Emitter<ConverterState> emit,
  ) async {
    emit(state.copyWith(from: state.to, to: state.from, snapshot: null));
    await _loadRates(state.from, emit);
  }

  void _onSaved(ConverterSaved event, Emitter<ConverterState> emit) {
    if (!state.canConvert) return;
    final operation = _convertCurrency(
      from: state.from,
      to: state.to,
      amount: state.amount!,
      rate: state.rate!,
    );
    emit(state.copyWith(lastSaved: operation));
  }
}
