/// FX quote relative to EUR: how many units of [code] equal 1 EUR
/// (e.g. 1 EUR = 1.47 CAD ⇒ [code] is CAD, [unitsPerEur] is 1.47).
///
/// Pass [demoUnitsPerEurByCode] into [RateExchangeAmountCard] (or build your own
/// `Map<String, double>` from the API). Replace the demo list when API data arrives.
class CurrencyRateModel {
  final String code;
  final double unitsPerEur;

  const CurrencyRateModel({
    required this.code,
    required this.unitsPerEur,
  });

  /// Demo quotes for transfer currency codes (EUR, GBP, USD, …).
  static const List<CurrencyRateModel> demoRatesAgainstEur = [
    CurrencyRateModel(code: 'EUR', unitsPerEur: 1.0),
    CurrencyRateModel(code: 'GBP', unitsPerEur: 0.86),
    CurrencyRateModel(code: 'USD', unitsPerEur: 1.08),
    CurrencyRateModel(code: 'CAD', unitsPerEur: 1.47),
    CurrencyRateModel(code: 'AED', unitsPerEur: 4.01),
    CurrencyRateModel(code: 'AUD', unitsPerEur: 1.65),
    CurrencyRateModel(code: 'CHF', unitsPerEur: 0.94),
  ];

  /// Map keyed by upper-case currency code → units of that currency per 1 EUR.
  static final Map<String, double> demoUnitsPerEurByCode = {
    for (final r in demoRatesAgainstEur) r.code.toUpperCase(): r.unitsPerEur,
  };
}
