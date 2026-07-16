import 'package:new_clean_architecture_riverpod_fintech/core/constants/asset_paths.dart';

class Bank {
  final String name;
  final String logoAsset;

  const Bank({required this.name, required this.logoAsset});

  static const List<Bank> banks = <Bank>[
    Bank(name: 'AB BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/AB_BANK_PLC.svg'),
    Bank(name: 'AGRANI BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/AGRANI_BANK_PLC.svg'),
    Bank(name: 'AL ARAFAH ISLAMI BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/AL-ARAFAH_ISLAMI_BANK.svg'),
    Bank(name: 'BANGLADESH COMMERCE BANK LTD', logoAsset: '${AssetPaths.bankLogoBase}/BANGLADESH_COMMERCE_BANK_LTD.svg'),
    Bank(name: 'BANGLADESH DEVELOPMENT BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/BANGLADESH_DEVELOPMENT_BANK_PLC.svg'),
    Bank(name: 'BANGLADESH KRISHI BANK', logoAsset: '${AssetPaths.bankLogoBase}/BANGLADESH_KRISHI_BANK.svg'),
    Bank(name: 'BANK AL FALAH LTD', logoAsset: '${AssetPaths.bankLogoBase}/BANK_AL_FALAH_LTD.svg'),
    Bank(name: 'BANK ASIA PLC', logoAsset: '${AssetPaths.bankLogoBase}/BANK_ASIA_PLC.svg'),
    Bank(name: 'BASIC BANK LIMITED', logoAsset: '${AssetPaths.bankLogoBase}/BASIC_BANK_LIMITED.svg'),
    Bank(name: 'BENGAL COMMERCIAL BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/BENGAL_COMMERCIAL_BANK_PLC.svg'),
    Bank(name: 'BRAC BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/BRAC_BANK_PLC.svg'),
    Bank(name: 'CITI BANK NA', logoAsset: '${AssetPaths.bankLogoBase}/CITI_BANK_NA.svg'),
    Bank(name: 'CITIZENS BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/CITIZENS_BANK_PLC.svg'),
    Bank(name: 'COMMERCIAL BANK OF CEYLON', logoAsset: '${AssetPaths.bankLogoBase}/COMMERCIAL_BANK_OF_CEYLON.svg'),
    Bank(name: 'COMMUNITY BANK BANGLADESH PLC', logoAsset: '${AssetPaths.bankLogoBase}/COMMUNITY_BANK_BANGLADESH_PLC.svg'),
    Bank(name: 'DHAKA BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/DHAKA_BANK_PLC.svg'),
    Bank(name: 'DUTCH BANGLA BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/DUTCH_BANGLA_BANK_PLC.svg'),
    Bank(name: 'EASTERN BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/EASTERN_BANK_PLC.svg'),
    Bank(name: 'EXIM BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/EXIM_BANK_PLC.svg'),
    Bank(name: 'FIRST SECURITY ISLAMI BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/FIRST_SECURITY_ISLAMI_BANK_PLC.svg'),
    Bank(name: 'GLOBAL ISLAMI BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/GLOBAL_ISLAMI_BANK_PLC.svg'),
    Bank(name: 'HABIB BANK LTD', logoAsset: '${AssetPaths.bankLogoBase}/HABIB_BANK_LTD.svg'),
    Bank(name: 'HSBC', logoAsset: '${AssetPaths.bankLogoBase}/HSBC.svg'),
    Bank(name: 'ICB ISLAMI BANK LTD', logoAsset: '${AssetPaths.bankLogoBase}/ICB_ISLAMI_BANK_LTD.svg'),
    Bank(name: 'IFIC BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/IFIC_BANK_PLC.svg'),
    Bank(name: 'ISLAMI BANK BANGLADESH PLC', logoAsset: '${AssetPaths.bankLogoBase}/ISLAMI_BANK_BANGLADESH_PLC.svg'),
    Bank(name: 'JAMUNA BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/JAMUNA_BANK_PLC.svg'),
    Bank(name: 'JANATA BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/JANATA_BANK_PLC.svg'),
    Bank(name: 'MEGHNA BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/MEGHNA_BANK_PLC.svg'),
    Bank(name: 'MERCANTILE BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/MERCANTILE_BANK_PLC.svg'),
    Bank(name: 'MIDLAND BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/MIDLAND_BANK_PLC.svg'),
    Bank(name: 'MODHUMOTI BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/MODHUMOTI_BANK_PLC.svg'),
    Bank(name: 'MUTUAL TRUST BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/MUTUAL_TRUST_BANK_PLC.svg'),
    Bank(name: 'NATIONAL BANK LTD', logoAsset: '${AssetPaths.bankLogoBase}/NATIONAL_BANK_LTD.svg'),
    Bank(name: 'NATIONAL BANK OF PAKISTAN', logoAsset: '${AssetPaths.bankLogoBase}/NATIONAL_BANK_OF_PAKISTAN.svg'),
    Bank(name: 'NRBC BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/NRBC_BANK_PLC.svg'),
    Bank(name: 'ONE BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/ONE_BANK_PLC.svg'),
    Bank(name: 'PADMA BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/PADMA_BANK_PLC.svg'),
    Bank(name: 'PREMIER BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/PREMIER_BANK_PLC.svg'),
    Bank(name: 'PRIME BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/PRIME_BANK_PLC.svg'),
    Bank(name: 'PUBALI BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/PUBALI_BANK_PLC.svg'),
    Bank(name: 'RAJSHAHI KRISHI UNNAYAN BANK', logoAsset: '${AssetPaths.bankLogoBase}/RAJSHAHI_KRISHI_UNNAYAN_BANK.svg'),
    Bank(name: 'RUPALI BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/RUPALI_BANK_PLC.svg'),
    Bank(name: 'SBAC BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/SBAC_BANK_PLC.svg'),
    Bank(name: 'SOCIAL ISLAMI BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/SOCIAL_ISLAMI_BANK_PLC.svg'),
    Bank(name: 'SONALI BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/SONALI_BANK_PLC.svg'),
    Bank(name: 'SOUTHEAST BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/SOUTHEAST_BANK_PLC.svg'),
    Bank(name: 'STANDARD BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/STANDARD_BANK_PLC.svg'),
    Bank(name: 'STANDARD CHARTERED BANK', logoAsset: '${AssetPaths.bankLogoBase}/STANDARD_CHARTERED_BANK.svg'),
    Bank(name: 'STATE BANK OF INDIA', logoAsset: '${AssetPaths.bankLogoBase}/STATE_BANK_OF_INDIA.svg'),
    Bank(name: 'THE CITY BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/THE_CITY_BANK_PLC.svg'),
    Bank(name: 'TRUST BANK LTD', logoAsset: '${AssetPaths.bankLogoBase}/TRUST_BANK_LTD.svg'),
    Bank(name: 'UTTARA BANK PLC', logoAsset: '${AssetPaths.bankLogoBase}/UTTARA_BANK_PLC.svg'),
    Bank(name: 'WOORI BANK', logoAsset: '${AssetPaths.bankLogoBase}/WOORI_BANK.svg'),
  ];

  static List<String> get bankNames => banks.map((b) => b.name).toList();

  /// Banks + cash payee options (Any Bank, Silver Cash Payee) for cash payee flow.
  static List<Bank> get banksForCashPayee => [
    Bank(name: 'Any Bank', logoAsset: AssetPaths.bankIcon),
    Bank(name: 'Silver Cash Payee', logoAsset: AssetPaths.bankIcon),
    ...banks,
  ];

  static const List<String> branchCities = <String>[
    'Dhaka',
    'Chittagong',
    'Sylhet',
    'Rajshahi',
  ];

  static const Map<String, List<String>> citiesByCountry = {
    'BD': ['Any City', 'Dhaka', 'Chittagong', 'Sylhet', 'Rajshahi', 'Khulna', 'Barisal'],
    'CY': ['Any City', 'Nicosia', 'Limassol', 'Larnaca', 'Paphos', 'Famagusta'],
    'IT': ['Any City', 'Rome', 'Milan', 'Naples', 'Turin', 'Florence', 'Venice'],
    'IN': ['Any City', 'Mumbai', 'Delhi', 'Bangalore', 'Chennai', 'Kolkata', 'Hyderabad'],
    'PK': ['Any City', 'Karachi', 'Lahore', 'Islamabad', 'Rawalpindi', 'Faisalabad'],
    'US': ['Any City', 'New York', 'Los Angeles', 'Chicago', 'Houston', 'Phoenix'],
    'GB': ['Any City', 'London', 'Manchester', 'Birmingham', 'Leeds', 'Liverpool'],
    'CA': ['Any City', 'Toronto', 'Vancouver', 'Montreal', 'Calgary', 'Ottawa'],
    'AU': ['Any City', 'Sydney', 'Melbourne', 'Brisbane', 'Perth', 'Adelaide'],
    'SA': ['Any City', 'Riyadh', 'Jeddah', 'Mecca', 'Medina', 'Dammam'],
    'AE': ['Any City', 'Dubai', 'Abu Dhabi', 'Sharjah', 'Ajman', 'Ras Al Khaimah'],
    'SG': ['Any City', 'Singapore'],
  };

  static List<String> citiesFor(String countryCode) {
    return citiesByCountry[countryCode] ?? ['Any City'];
  }

  /// Sample rate for cash payee display. In production, would come from API.
  static const String sampleRate = '163.60 BDT';

  static const Map<String, List<String>> branchesByCity =
      <String, List<String>>{
        'Dhaka': <String>[
          'Banani Branch',
          'Gulshan Branch',
          'Motijheel Branch',
          'Uttara Branch',
        ],
        'Chittagong': <String>[
          'Agrabad Branch',
          'Chawkbazar Branch',
          'Panchlaish Branch',
        ],
        'Sylhet': <String>[
          'Zindabazar Branch',
          'Ambarkhana Branch',
          'Shibgonj Branch',
        ],
        'Rajshahi': <String>[
          'Shaheb Bazar Branch',
          'New Market Branch',
          'Uposhohor Branch',
        ],
      };

  static List<String> branchesFor(String? city) {
    if (city == null) return <String>[];
    return branchesByCity[city] ?? <String>[];
  }

  static String nameAt(int index) {
    if (banks.isEmpty) return '';
    final int safeIndex = index % banks.length;
    return banks[safeIndex].name;
  }

  static String? logoAt(int index) {
    if (banks.isEmpty) return null;
    final int safeIndex = index % banks.length;
    return banks[safeIndex].logoAsset;
  }

  static String? logoByName(String bankName) {
    try {
      return banks.firstWhere(
        (Bank bank) => bank.name.toUpperCase() == bankName.toUpperCase(),
      ).logoAsset;
    } catch (_) {
      return null;
    }
  }

  static Bank? bankByName(String bankName) {
    try {
      return banks.firstWhere(
        (Bank bank) => bank.name.toUpperCase() == bankName.toUpperCase(),
      );
    } catch (_) {
      return null;
    }
  }
}
