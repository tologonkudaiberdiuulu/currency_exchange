class AppConstants {
  const AppConstants._();

  static const String exchangeApiKey = String.fromEnvironment(
    'EXCHANGE_API_KEY',
    defaultValue: '6dd094ba45f374b22b542760',
  );

  static const String exchangeApiBaseUrl = String.fromEnvironment(
    'EXCHANGE_API_BASE_URL',
    defaultValue: 'https://v6.exchangerate-api.com/v6/',
  );

  static String latestRatesPath(String baseCode) =>
      '$exchangeApiKey/latest/$baseCode';

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  static const String historyStorageKey = 'conversion_history';

  static const String cachedRatesKeyPrefix = 'cached_rates_';

  static const int maxHistoryEntries = 10;
}
