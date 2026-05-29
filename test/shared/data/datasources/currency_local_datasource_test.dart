import 'package:currency_exchange/core/constants/app_constants.dart';
import 'package:currency_exchange/shared/data/datasources/currency_local_datasource.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/test_data.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SharedPreferences prefs;
  late CurrencyLocalDataSourceImpl dataSource;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    dataSource = CurrencyLocalDataSourceImpl(prefs);
  });

  test('returns null when nothing is cached', () async {
    expect(await dataSource.getCachedRates('USD'), isNull);
  });

  test('caches and reads back a rates model', () async {
    await dataSource.cacheRates('USD', tResponseModel);

    final cached = await dataSource.getCachedRates('USD');
    expect(cached, tResponseModel);
  });

  test('caches per base code independently', () async {
    await dataSource.cacheRates('USD', tResponseModel);
    expect(await dataSource.getCachedRates('EUR'), isNull);
  });

  test('returns null for corrupt cache instead of throwing', () async {
    await prefs.setString(
      '${AppConstants.cachedRatesKeyPrefix}USD',
      'not json',
    );
    expect(await dataSource.getCachedRates('USD'), isNull);
  });
}
