import 'package:bloc_test/bloc_test.dart';
import 'package:currency_exchange/core/theme/theme_bloc/theme_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/mocks.dart';

void main() {
  late MockThemeLocalDataSource storage;

  setUpAll(() => registerFallbackValue(ThemeMode.system));

  setUp(() {
    storage = MockThemeLocalDataSource();
    when(() => storage.saveThemeMode(any())).thenAnswer((_) async {});
  });

  test('initial state is the persisted theme mode', () {
    when(() => storage.themeMode).thenReturn(ThemeMode.dark);
    expect(ThemeBloc(storage).state, const ThemeState(ThemeMode.dark));
  });

  blocTest<ThemeBloc, ThemeState>(
    'changed persists and emits the new mode',
    build: () {
      when(() => storage.themeMode).thenReturn(ThemeMode.system);
      return ThemeBloc(storage);
    },
    act: (bloc) => bloc.add(const ThemeEvent.changed(ThemeMode.light)),
    expect: () => const [ThemeState(ThemeMode.light)],
    verify: (_) =>
        verify(() => storage.saveThemeMode(ThemeMode.light)).called(1),
  );
}
