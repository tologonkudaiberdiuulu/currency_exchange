import 'package:bloc_test/bloc_test.dart';
import 'package:currency_exchange/core/theme/theme_local_datasource.dart';
import 'package:currency_exchange/features/converter/presentation/bloc/converter_bloc.dart';
import 'package:currency_exchange/features/converter/presentation/bloc/converter_event.dart';
import 'package:currency_exchange/features/converter/presentation/bloc/converter_state.dart';
import 'package:currency_exchange/features/history/data/datasources/history_local_datasource.dart';
import 'package:currency_exchange/features/history/domain/repositories/history_repository.dart';
import 'package:currency_exchange/features/history/domain/usecases/clear_history.dart';
import 'package:currency_exchange/features/history/domain/usecases/get_history.dart';
import 'package:currency_exchange/features/history/domain/usecases/save_operation.dart';
import 'package:currency_exchange/features/history/presentation/bloc/history_bloc.dart';
import 'package:currency_exchange/features/history/presentation/bloc/history_event.dart';
import 'package:currency_exchange/features/history/presentation/bloc/history_state.dart';
import 'package:currency_exchange/features/rates/domain/usecases/get_rates.dart';
import 'package:currency_exchange/features/rates/presentation/bloc/rates_bloc.dart';
import 'package:currency_exchange/features/rates/presentation/bloc/rates_event.dart';
import 'package:currency_exchange/features/rates/presentation/bloc/rates_state.dart';
import 'package:currency_exchange/shared/data/datasources/currency_local_datasource.dart';
import 'package:currency_exchange/shared/data/datasources/currency_remote_datasource.dart';
import 'package:currency_exchange/shared/domain/repositories/currency_repository.dart';
import 'package:mocktail/mocktail.dart';

class MockCurrencyRepository extends Mock implements CurrencyRepository {}

class MockHistoryRepository extends Mock implements HistoryRepository {}

class MockCurrencyRemoteDataSource extends Mock
    implements CurrencyRemoteDataSource {}

class MockCurrencyLocalDataSource extends Mock
    implements CurrencyLocalDataSource {}

class MockHistoryLocalDataSource extends Mock
    implements HistoryLocalDataSource {}

class MockThemeLocalDataSource extends Mock implements ThemeLocalDataSource {}

class MockGetRates extends Mock implements GetRates {}

class MockGetHistory extends Mock implements GetHistory {}

class MockSaveOperation extends Mock implements SaveOperation {}

class MockClearHistory extends Mock implements ClearHistory {}

class MockRatesBloc extends MockBloc<RatesEvent, RatesState>
    implements RatesBloc {}

class MockConverterBloc extends MockBloc<ConverterEvent, ConverterState>
    implements ConverterBloc {}

class MockHistoryBloc extends MockBloc<HistoryEvent, HistoryState>
    implements HistoryBloc {}
