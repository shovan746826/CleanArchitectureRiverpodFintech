import 'package:new_clean_architecture_riverpod_fintech/core/constants/asset_paths.dart';

class MobileWalletModel {
  final String name;
  final String svgPath;
  final String rate;
  final String countryCode;

  const MobileWalletModel({
    required this.name,
    required this.svgPath,
    required this.rate,
    required this.countryCode,
  });

  static const List<MobileWalletModel> _allWallets = [
    // Bangladesh
    MobileWalletModel(
      name: 'bKash',
      svgPath: AssetPaths.bkashLogo,
      rate: '163.60 BDT',
      countryCode: 'BD',
    ),
    MobileWalletModel(
      name: 'Rocket',
      svgPath: AssetPaths.rocketLogo,
      rate: '163.60 BDT',
      countryCode: 'BD',
    ),
    MobileWalletModel(
      name: 'Nagad',
      svgPath: AssetPaths.nagadLogo,
      rate: '163.00 BDT',
      countryCode: 'BD',
    ),
    // Italy
    MobileWalletModel(
      name: 'Nec Pay',
      svgPath: AssetPaths.necPayLogo,
      rate: '€ 1.00',
      countryCode: 'IT',
    ),
  ];

  /// Returns wallets for the given country code. Returns empty list for unsupported countries.
  static List<MobileWalletModel> walletsByCountry(String countryCode) {
    return _allWallets
        .where((w) => w.countryCode == countryCode)
        .toList();
  }

  /// Legacy: all wallets (for backward compatibility). Prefer [walletsByCountry].
  static List<MobileWalletModel> get wallets => _allWallets;
}
