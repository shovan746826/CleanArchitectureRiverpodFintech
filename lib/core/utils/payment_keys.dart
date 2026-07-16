const keysToKeep = [
  "baseKey",
  "siteRef",
  "remName",
  "remBirthDate",
  "remSurName",
  "remBalance",
  "remCountryIsoCode",
  "remitterCurrencyISO",
  "remAddress",
  "remAddress1",
  "remAddress2",
  "remZipCode",
  "remProvinence",
  "remEmailAddress",
  "remPhoneNo",
  "remCity",
];



class RemitterPaymentInfo {
  final String? baseKey;
  final String? siteRef;
  final String? remName;
  final String? remBirthDate;
  final String? remSurName;
  final dynamic remBalance;
  final String? remCountryIsoCode;
  final String? remitterCurrencyISO;
  final String? remAddress;
  final String? remAddress1;
  final String? remAddress2;
  final String? remZipCode;
  final String? remProvinence;
  final String? remEmailAddress;
  final String? remPhoneNo;
  final String? remCity;

  RemitterPaymentInfo({
    this.baseKey,
    this.siteRef,
    this.remName,
    this.remBirthDate,
    this.remSurName,
    this.remBalance,
    this.remCountryIsoCode,
    this.remitterCurrencyISO,
    this.remAddress,
    this.remAddress1,
    this.remAddress2,
    this.remZipCode,
    this.remProvinence,
    this.remEmailAddress,
    this.remPhoneNo,
    this.remCity,
  });

  factory RemitterPaymentInfo.fromJson(Map<String, dynamic> json) {
    return RemitterPaymentInfo(
      baseKey: json["baseKey"],
      siteRef: json["siteRef"],
      remName: json["remName"],
      remBirthDate: json["remBirthDate"],
      remSurName: json["remSurName"],
      remBalance: json["remBalance"],
      remCountryIsoCode: json["remCountryIsoCode"],
      remitterCurrencyISO: json["remitterCurrencyISO"],
      remAddress: json["remAddress"],
      remAddress1: json["remAddress1"],
      remAddress2: json["remAddress2"],
      remZipCode: json["remZipCode"],
      remProvinence: json["remProvinence"],
      remEmailAddress: json["remEmailAddress"],
      remPhoneNo: json["remPhoneNo"],
      remCity: json["remCity"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "baseKey": baseKey,
      "siteRef": siteRef,
      "remName": remName,
      "remBirthDate": remBirthDate,
      "remSurName": remSurName,
      "remBalance": remBalance,
      "remCountryIsoCode": remCountryIsoCode,
      "remitterCurrencyISO": remitterCurrencyISO,
      "remAddress": remAddress,
      "remAddress1": remAddress1,
      "remAddress2": remAddress2,
      "remZipCode": remZipCode,
      "remProvinence": remProvinence,
      "remEmailAddress": remEmailAddress,
      "remPhoneNo": remPhoneNo,
      "remCity": remCity,
    };
  }
}