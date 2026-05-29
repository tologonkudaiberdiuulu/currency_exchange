import 'package:currency_exchange/core/error/failures.dart';
import 'package:currency_exchange/features/history/domain/usecases/clear_history.dart';
import 'package:currency_exchange/features/history/domain/usecases/get_history.dart';
import 'package:currency_exchange/features/history/domain/usecases/save_operation.dart';
import 'package:currency_exchange/shared/domain/entities/conversion_operation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../../../helpers/test_data.dart';

void main() {
  late MockHistoryRepository repository;

  setUpAll(() => registerFallbackValue(tOperation));

  setUp(() => repository = MockHistoryRepository());

  group('GetHistory', () {
    test('returns operations from the repository', () async {
      when(() => repository.getHistory()).thenAnswer((_) async => [tOperation]);

      final result = await GetHistory(repository)();

      expect(result, [tOperation]);
      verify(() => repository.getHistory()).called(1);
    });

    test('propagates failures', () {
      when(() => repository.getHistory()).thenThrow(const CacheFailure());
      expect(GetHistory(repository).call, throwsA(isA<CacheFailure>()));
    });

    test('returns an empty list when there is no history', () async {
      when(
        () => repository.getHistory(),
      ).thenAnswer((_) async => <ConversionOperation>[]);
      expect(await GetHistory(repository)(), isEmpty);
    });
  });

  group('SaveOperation', () {
    test('forwards the operation to the repository', () async {
      when(() => repository.saveOperation(any())).thenAnswer((_) async {});

      await SaveOperation(repository)(tOperation);

      verify(() => repository.saveOperation(tOperation)).called(1);
    });
  });

  group('ClearHistory', () {
    test('delegates to the repository', () async {
      when(() => repository.clearHistory()).thenAnswer((_) async {});

      await ClearHistory(repository)();

      verify(() => repository.clearHistory()).called(1);
    });
  });
}
