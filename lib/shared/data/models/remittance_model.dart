class RemittanceModel {
  int? itemID;
  int? franchiseGroupID;
  int? sequenceID;
  int? exchangeID;
  String? country;
  String? currency;
  dynamic issueRate;
  dynamic issueRate1;
  dynamic issueRate2;
  dynamic paymentRate;
  String? phoneNo;
  String? emailAddress;
  String? subject;
  String? message;
  String? policyDetail;
  String? tremsAndConditions;
  String? publishingDate;
  List<Remittance>? remittances;

  String? endDate;
  String? startDate;
  bool? includeLastTran;

  String? remitterName;
  String? remitterSurname;
  String? countryIsoCode;
  String? currencyIsoCode;

  String? remAddress;
  String? remAddress1;
  String? remAddress2;
  String? remAddress3;

  String? billingCity;
  String? remEmailAddress;
  String? remZipCode;
  String? remProvince;

  int? processId;

  bool? isAuthenicated;
  int? pageSize;
  int? currentPageNumber;

  bool? returnStatus;

  RemittanceModel({
    this.itemID,
    this.franchiseGroupID,
    this.sequenceID,
    this.exchangeID,
    this.country,
    this.currency,
    this.issueRate,
    this.issueRate1,
    this.issueRate2,
    this.paymentRate,
    this.phoneNo,
    this.emailAddress,
    this.subject,
    this.message,
    this.policyDetail,
    this.tremsAndConditions,
    this.publishingDate,
    this.remittances,
    this.endDate,
    this.startDate,
    this.includeLastTran,
    this.remitterName,
    this.remitterSurname,
    this.countryIsoCode,
    this.currencyIsoCode,
    this.remAddress,
    this.remAddress1,
    this.remAddress2,
    this.remAddress3,
    this.billingCity,
    this.remEmailAddress,
    this.remZipCode,
    this.remProvince,
    this.processId,
    this.isAuthenicated,
    this.pageSize,
    this.currentPageNumber,
    this.returnStatus,
  });

  factory RemittanceModel.fromJson(Map<String, dynamic> json) {
    return RemittanceModel(
      itemID: json['itemID'],
      franchiseGroupID: json['franchiseGroupID'],
      sequenceID: json['sequenceID'],
      exchangeID: json['exchangeID'],
      country: json['country'],
      currency: json['currency'],
      issueRate: json['issueRate'],
      issueRate1: json['issueRate1'],
      issueRate2: json['issueRate2'],
      paymentRate: json['paymentRate'],
      phoneNo: json['phoneNo'],
      emailAddress: json['emailAddress'],
      subject: json['subject'],
      message: json['message'],
      policyDetail: json['policyDetail'],
      tremsAndConditions: json['tremsAndConditions'],
      publishingDate: json['publishingDate'],
      remittances: (json['remittances'] as List?)
          ?.map((e) => Remittance.fromJson(e))
          .toList(),
      endDate: json['endDate'],
      startDate: json['startDate'],
      includeLastTran: json['includeLastTran'],
      remitterName: json['remitterName'],
      remitterSurname: json['remitterSurname'],
      countryIsoCode: json['countryIsoCode'],
      currencyIsoCode: json['currencyIsoCode'],
      remAddress: json['remAddress'],
      remAddress1: json['remAddress1'],
      remAddress2: json['remAddress2'],
      remAddress3: json['remAddress3'],
      billingCity: json['billingCity'],
      remEmailAddress: json['remEmailAddress'],
      remZipCode: json['remZipCode'],
      remProvince: json['remProvince'],
      processId: json['processId'],
      isAuthenicated: json['isAuthenicated'],
      pageSize: json['pageSize'],
      currentPageNumber: json['currentPageNumber'],
      returnStatus: json['returnStatus'],
    );
  }
}


class Remittance {
  int? ttid;
  String? remittanceNoPrefix;
  double? adjustedDCAmount;
  String? beneAccNo;
  String? benePhone;
  int? beneAccTypeID;
  double? beneAmount;
  String? beneBankName;
  int? beneBankBranchID;
  int? beneBankID;
  String? beneBranchName;
  String? beneBrnAddress;
  int? beneCountryID;
  int? beneCurrencyID;
  int? beneficiaryID;
  int? relationID;

  double? equiAmount;
  double? equiCommission;

  String? issueDate;
  String? maturityDate;

  String? beneficiaryName;
  String? beneficiarySurname;

  String? beneCurrencyCode;
  String? remittanceNo;
  String? modeDetail;

  String? cancelledAppliedDate;
  String? cancelledAuthorisedDate;
  String? cancelledRefundedDate;

  int? holdStatus;
  int? errorCode;

  String? lastStatus;
  bool? cantRepay;
  String? stPayRefStatus;

  bool? returnStatus;

  Remittance({
    this.ttid,
    this.remittanceNoPrefix,
    this.adjustedDCAmount,
    this.beneAccNo,
    this.benePhone,
    this.beneAccTypeID,
    this.beneAmount,
    this.beneBankName,
    this.beneBankBranchID,
    this.beneBankID,
    this.beneBranchName,
    this.beneBrnAddress,
    this.beneCountryID,
    this.beneCurrencyID,
    this.beneficiaryID,
    this.relationID,
    this.equiAmount,
    this.equiCommission,
    this.issueDate,
    this.maturityDate,
    this.beneficiaryName,
    this.beneficiarySurname,
    this.beneCurrencyCode,
    this.remittanceNo,
    this.modeDetail,
    this.cancelledAppliedDate,
    this.cancelledAuthorisedDate,
    this.cancelledRefundedDate,
    this.holdStatus,
    this.errorCode,
    this.lastStatus,
    this.cantRepay,
    this.stPayRefStatus,
    this.returnStatus,
  });

  factory Remittance.fromJson(Map<String, dynamic> json) {
    return Remittance(
      ttid: json['ttid'],
      remittanceNoPrefix: json['remittanceNoPrefix'],
      adjustedDCAmount: (json['adjustedDCAmount'] as num?)?.toDouble(),
      beneAccNo: json['beneAccNo'],
      benePhone: json['benePhone'],
      beneAccTypeID: json['beneAccTypeID'],
      beneAmount: (json['beneAmount'] as num?)?.toDouble(),
      beneBankName: json['beneBankName'],
      beneBankBranchID: json['beneBankBranchID'],
      beneBankID: json['beneBankID'],
      beneBranchName: json['beneBranchName'],
      beneBrnAddress: json['beneBrnAddress'],
      beneCountryID: json['beneCountryID'],
      beneCurrencyID: json['beneCurrencyID'],
      beneficiaryID: json['beneficiaryID'],
      relationID: json['relationID'],
      equiAmount: (json['equiAmount'] as num?)?.toDouble(),
      equiCommission: (json['equiCommission'] as num?)?.toDouble(),
      issueDate: json['issueDate'],
      maturityDate: json['maturityDate'],
      beneficiaryName: json['beneficiaryName'],
      beneficiarySurname: json['beneficiarySurname'],
      beneCurrencyCode: json['beneCurrencyCode'],
      remittanceNo: json['remittanceNo'],
      modeDetail: json['modeDetail'],
      cancelledAppliedDate: json['cancelledAppliedDate'],
      cancelledAuthorisedDate: json['cancelledAuthorisedDate'],
      cancelledRefundedDate: json['cancelledRefundedDate'],
      holdStatus: json['holdStatus'],
      errorCode: json['errorCode'],
      lastStatus: json['lastStatus'],
      cantRepay: json['cantRepay'],
      stPayRefStatus: json['stPayRefStatus'],
      returnStatus: json['returnStatus'],
    );
  }
}