enum Currency {
  kgs(code: 'KGS', symbol: 'с', flagAsset: 'assets/icons/som.png'),
  usd(code: 'USD', symbol: r'$', flagAsset: 'assets/icons/dollar.png'),
  eur(code: 'EUR', symbol: '€', flagAsset: 'assets/icons/euro.png'),
  rub(code: 'RUB', symbol: '₽', flagAsset: 'assets/icons/rub.png');

  const Currency({
    required this.code,
    required this.symbol,
    required this.flagAsset,
  });

  final String code;
  final String symbol;
  final String flagAsset;

  static Currency? fromCode(String code) {
    for (final currency in Currency.values) {
      if (currency.code == code) return currency;
    }
    return null;
  }
}
