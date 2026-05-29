import 'package:currency_exchange/core/constants/app_constants.dart';
import 'package:currency_exchange/features/history/data/datasources/history_local_datasource.dart';
import 'package:currency_exchange/features/history/data/models/conversion_operation_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../helpers/test_data.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SharedPreferences prefs;
  late HistoryLocalDataSourceImpl dataSource;

  ConversionOperationModel op(double amount) =>
      tOperationModel.copyWith(amount: amount);

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    dataSource = HistoryLocalDataSourceImpl(prefs);
  });

  test('returns an empty list when nothing is stored', () async {
    expect(await dataSource.getHistory(), isEmpty);
  });

  test('persists and reads back an operation', () async {
    await dataSource.saveOperation(op(5));

    final stored = await dataSource.getHistory();
    expect(stored, hasLength(1));
    expect(stored.first.amount, 5);
  });

  test('keeps newest first', () async {
    await dataSource.saveOperation(op(1));
    await dataSource.saveOperation(op(2));

    final stored = await dataSource.getHistory();
    expect(stored.map((e) => e.amount), [2, 1]);
  });

  test('caps history at the configured maximum (FIFO)', () async {
    for (var i = 1; i <= AppConstants.maxHistoryEntries + 2; i++) {
      await dataSource.saveOperation(op(i.toDouble()));
    }

    final stored = await dataSource.getHistory();
    expect(stored, hasLength(AppConstants.maxHistoryEntries));

    expect(
      stored.first.amount,
      (AppConstants.maxHistoryEntries + 2).toDouble(),
    );
    expect(stored.last.amount, 3);
  });

  test('clearHistory removes all stored operations', () async {
    await dataSource.saveOperation(op(1));
    await dataSource.clearHistory();

    expect(await dataSource.getHistory(), isEmpty);
  });
}
