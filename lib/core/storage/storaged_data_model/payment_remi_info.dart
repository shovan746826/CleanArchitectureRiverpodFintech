

class RemitterPaymentInfo {
  final String baseKey;
  final String siteRef;
  final String remName;
  final String remBirthDate;
  final String remSurName;
  final double remBalance;
  final String remCountryIsoCode;
  final String remitterCurrencyIso;
  final String remAddress;
  final String remAddress1;
  final String remAddress2;
  final String remZipCode;
  final String remProvinence;
  final String remEmailAddress;
  final String remPhoneNo;
  final String remCity;
  final int returnStatus;
  final String error;

  RemitterPaymentInfo({
    required this.baseKey,
    required this.siteRef,
    required this.remName,
    required this.remBirthDate,
    required this.remSurName,
    required this.remBalance,
    required this.remCountryIsoCode,
    required this.remitterCurrencyIso,
    required this.remAddress,
    required this.remAddress1,
    required this.remAddress2,
    required this.remZipCode,
    required this.remProvinence,
    required this.remEmailAddress,
    required this.remPhoneNo,
    required this.remCity,
    required this.returnStatus,
    required this.error,
  });

  factory RemitterPaymentInfo.fromJson(Map<String, dynamic> json) {
    return RemitterPaymentInfo(
      baseKey: json['baseKey'] ?? '',
      siteRef: json['siteRef'] ?? '',
      remName: json['remName'] ?? '',
      remBirthDate: json['remBirthDate'] ?? '',
      remSurName: json['remSurName'] ?? '',
      remBalance: (json['remBalance'] ?? 0.0),
      remCountryIsoCode: json['remCountryIsoCode'] ?? '',
      remitterCurrencyIso: json['remitterCurrencyISO'] ?? '',
      remAddress: json['remAddress'] ?? '',
      remAddress1: json['remAddress1'] ?? '',
      remAddress2: json['remAddress2'] ?? '',
      remZipCode: json['remZipCode'] ?? '',
      remProvinence: json['remProvinence'] ?? '',
      remEmailAddress: json['remEmailAddress'] ?? '',
      remPhoneNo: json['remPhoneNo'] ?? '',
      remCity: json['remCity'] ?? '',
      returnStatus: json['returnStatus'] ?? 0,
      error: json['error'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'baseKey': baseKey,
      'siteRef': siteRef,
      'remName': remName,
      'remBirthDate': remBirthDate,
      'remSurName': remSurName,
      'remBalance': remBalance,
      'remCountryIsoCode': remCountryIsoCode,
      'remitterCurrencyISO': remitterCurrencyIso,
      'remAddress': remAddress,
      'remAddress1': remAddress1,
      'remAddress2': remAddress2,
      'remZipCode': remZipCode,
      'remProvinence': remProvinence,
      'remEmailAddress': remEmailAddress,
      'remPhoneNo': remPhoneNo,
      'remCity': remCity,
      'returnStatus': returnStatus,
      'error': error,
    };
  }
}