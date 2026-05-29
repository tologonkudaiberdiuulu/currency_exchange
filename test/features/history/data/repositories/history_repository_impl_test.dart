import 'package:currency_exchange/core/error/exceptions.dart';
import 'package:currency_exchange/core/error/failures.dart';
import 'package:currency_exchange/features/history/data/models/conversion_operation_model.dart';
import 'package:currency_exchange/features/history/data/repositories/history_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../../../helpers/test_data.dart';

void main() {
  late MockHistoryLocalDataSource local;
  late HistoryRepositoryImpl repository;

  setUpAll(() => registerFallbackValue(tOperationModel));

  setUp(() {
    local = MockHistoryLocalDataSource();
    repository = HistoryRepositoryImpl(local);
  });

  test('getHistory maps stored models to entities', () async {
    when(() => local.getHistory()).thenAnswer((_) async => [tOperationModel]);

    final result = await repository.getHistory();

    expect(result, [tOperation]);
  });

  test('saveOperation converts the entity to a model', () async {
    when(() => local.saveOperation(any())).thenAnswer((_) async {});

    await repository.saveOperation(tOperation);

    final captured =
        verify(() => local.saveOperation(captureAny())).captured.single
            as ConversionOperationModel;
    expect(captured.fromCode, 'USD');
    expect(captured.toCode, 'KGS');
  });

  test('clearHistory delegates to the local source', () async {
    when(() => local.clearHistory()).thenAnswer((_) async {});

    await repository.clearHistory();

    verify(() => local.clearHistory()).called(1);
  });

  test('wraps CacheException into CacheFailure', () {
    when(() => local.getHistory()).thenThrow(const CacheException());

    expect(repository.getHistory, throwsA(isA<CacheFailure>()));
  });
}
