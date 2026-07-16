import 'package:new_clean_architecture_riverpod_fintech/core/constants/constants.dart';

/// Static currency metadata for remittance / send-money flows.
class CurrencyModel {
  final String code;
  final String name;
  final String? flagPath;

  const CurrencyModel({
    required this.code,
    required this.name,
    this.flagPath,
  });

  static const List<CurrencyModel> sepaCurrencies = [
    CurrencyModel(code: 'EUR', name: 'Euro', flagPath: AssetPaths.eurFlag),
    CurrencyModel(code: 'GBP', name: 'Pound', flagPath: AssetPaths.gbpFlag),
    CurrencyModel(code: 'USD', name: 'Dollar', flagPath: AssetPaths.usdFlag),
  ];

  static const List<CurrencyModel> transferCurrencies = [
    CurrencyModel(code: 'EUR', name: 'Euro', flagPath: AssetPaths.eurFlag),
    CurrencyModel(code: 'GBP', name: 'Pound', flagPath: AssetPaths.gbpFlag),
    CurrencyModel(code: 'USD', name: 'Dollar', flagPath: AssetPaths.usdFlag),
    CurrencyModel(code: 'CAD', name: 'Canadian Dollar', flagPath: AssetPaths.cadFlag),
    CurrencyModel(code: 'AED', name: 'UAE Dirham', flagPath: AssetPaths.aedFlag),
    CurrencyModel(code: 'AUD', name: 'Australian Dollar', flagPath: AssetPaths.audFlag),
    CurrencyModel(code: 'CHF', name: 'Switzerland Franc', flagPath: AssetPaths.chfFlag),
  ];
}
