import 'package:currency_exchange/core/theme/theme_local_datasource.dart';
import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'theme_bloc.freezed.dart';
part 'theme_event.dart';
part 'theme_state.dart';

@lazySingleton
class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc(this._storage) : super(ThemeState(_storage.themeMode)) {
    on<ThemeChanged>((event, emit) async {
      await _storage.saveThemeMode(event.mode);
      emit(ThemeState(event.mode));
    });
  }

  final ThemeLocalDataSource _storage;
}
