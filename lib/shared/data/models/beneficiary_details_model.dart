// class BeneficiaryDetailsModel {
//   final int? beneficiaryID;
//   final int? exchangeID;
//   final int? remitterID;
//   final int? modeID;
//   final String? modeName;
//   final int? countryID;
//   final String? countryName;
//   final int? companyID;
//   final int? subCompanyID;
//   final String? subCompanyCode;
//   final String? subCompanyName;
//   final int? subCompanyBranchID;
//   final String? subCompanyBranchCode;
//   final String? subCompanyBranchName;
//   final int? currencyID;
//   final String? currencyName;
//   final String? currencyISOCode;
//   final String? surname;
//   final String? name;
//   final String? otherName;
//   final String? fullName;
//   final String? sex;
//   final int? relationID;
//   final String? nationality;
//   final int? nationalityID;
//   final String? phoneNo;
//   final String? emailAddress;
//   final DateTime? documentIssueDate;
//   final DateTime? documentValidUpto;
//   final String? documentIssuedBy;
//   final int? accountTypeID;
//   final String? accountCode;
//   final String? accountNo;
//   final int? bankID;
//   final String? bankCode;
//   final String? bankName;
//   final int? bankBranchID;
//   final String? bankBranchCode;
//   final String? bankBranchName;
//   final String? bankBranchAddr;
//   final bool? canIssueUnlimited;
//   final double? limitAmount;
//   final int? status;
//   final String? subcompanyCity;
//   final String? bankCity;
//   final String? statusDetail;
//   final String? beneficiaryBankName;
//   final String? addressLine;
//   final String? fullAddress;
//   final String? detail;
//   final String? detail1;
//   final String? detail2;
//   final String? detail3;
//   final String? detail4;
//   final String? detail5;
//   final String? detail6;
//   final DateTime? lstBLChkDate;
//   final int? returnStatus;
//   final String? error;

//   BeneficiaryDetailsModel({
//     this.beneficiaryID,
//     this.exchangeID,
//     this.remitterID,
//     this.modeID,
//     this.modeName,
//     this.countryID,
//     this.countryName,
//     this.companyID,
//     this.subCompanyID,
//     this.subCompanyCode,
//     this.subCompanyName,
//     this.subCompanyBranchID,
//     this.subCompanyBranchCode,
//     this.subCompanyBranchName,
//     this.currencyID,
//     this.currencyName,
//     this.currencyISOCode,
//     this.surname,
//     this.name,
//     this.otherName,
//     this.fullName,
//     this.sex,
//     this.relationID,
//     this.nationality,
//     this.nationalityID,
//     this.phoneNo,
//     this.emailAddress,
//     this.documentIssueDate,
//     this.documentValidUpto,
//     this.documentIssuedBy,
//     this.accountTypeID,
//     this.accountCode,
//     this.accountNo,
//     this.bankID,
//     this.bankCode,
//     this.bankName,
//     this.bankBranchID,
//     this.bankBranchCode,
//     this.bankBranchName,
//     this.bankBranchAddr,
//     this.canIssueUnlimited,
//     this.limitAmount,
//     this.status,
//     this.subcompanyCity,
//     this.bankCity,
//     this.statusDetail,
//     this.beneficiaryBankName,
//     this.addressLine,
//     this.fullAddress,
//     this.detail,
//     this.detail1,
//     this.detail2,
//     this.detail3,
//     this.detail4,
//     this.detail5,
//     this.detail6,
//     this.lstBLChkDate,
//     this.returnStatus,
//     this.error,
//   });

//   factory BeneficiaryDetailsModel.fromJson(Map<String, dynamic> json) {
//     String? safeString(dynamic v) {
//       final s = (v as String?)?.trim();
//       return (s == null || s.isEmpty) ? null : s;
//     }

//     DateTime? safeDate(dynamic v) {
//       if (v == null) return null;
//       return DateTime.tryParse(v.toString());
//     }

//     return BeneficiaryDetailsModel(
//       beneficiaryID: json['beneficiaryID'] as int?,
//       exchangeID: json['exchangeID'] as int?,
//       remitterID: json['remitterID'] as int?,
//       modeID: json['modeID'] as int?,
//       modeName: safeString(json['modeName']),
//       countryID: json['countryID'] as int?,
//       countryName: safeString(json['countryName']),
//       companyID: json['companyID'] as int?,
//       subCompanyID: json['subCompanyID'] as int?,
//       subCompanyCode: safeString(json['subCompanyCode']),
//       subCompanyName: safeString(json['subCompanyName']),
//       subCompanyBranchID: json['subCompanyBranchID'] as int?,
//       subCompanyBranchCode: safeString(json['subCompanyBranchCode']),
//       subCompanyBranchName: safeString(json['subCompanyBranchName']),
//       currencyID: json['currencyID'] as int?,
//       currencyName: safeString(json['currencyName']),
//       currencyISOCode: safeString(json['currencyISOCode']),
//       surname: safeString(json['surname']),
//       name: safeString(json['name']),
//       otherName: safeString(json['otherName']),
//       fullName: safeString(json['fullName']),
//       sex: safeString(json['sex']),
//       relationID: json['relationID'] as int?,
//       nationality: safeString(json['nationality']),
//       nationalityID: json['nationalityID'] as int?,
//       phoneNo: safeString(json['phoneNo']),
//       emailAddress: safeString(json['emailAddress']),
//       documentIssueDate: safeDate(json['documentIssueDate']),
//       documentValidUpto: safeDate(json['documentValidUpto']),
//       documentIssuedBy: safeString(json['documentIssuedBy']),
//       accountTypeID: json['accountTypeID'] as int?,
//       accountCode: safeString(json['accountCode']),
//       accountNo: safeString(json['accountNo']),
//       bankID: json['bankID'] as int?,
//       bankCode: safeString(json['bankCode']),
//       bankName: safeString(json['bankName']),
//       bankBranchID: json['bankBranchID'] as int?,
//       bankBranchCode: safeString(json['bankBranchCode']),
//       bankBranchName: safeString(json['bankBranchName']),
//       bankBranchAddr: safeString(json['bankBranchAddr']),
//       canIssueUnlimited: json['canIssueUnlimited'] as bool?,
//       limitAmount: (json['limitAmount'] as num?)?.toDouble(),
//       status: json['status'] as int?,
//       subcompanyCity: safeString(json['subcompanyCity']),
//       bankCity: safeString(json['bankCity']),
//       statusDetail: safeString(json['statusDetail']),
//       beneficiaryBankName: safeString(json['beneficiaryBankName']),
//       addressLine: safeString(json['addressLine']),
//       fullAddress: safeString(json['fullAddress']),
//       detail: safeString(json['detail']),
//       detail1: safeString(json['detail1']),
//       detail2: safeString(json['detail2']),
//       detail3: safeString(json['detail3']),
//       detail4: safeString(json['detail4']),
//       detail5: safeString(json['detail5']),
//       detail6: safeString(json['detail6']),
//       lstBLChkDate: safeDate(json['lstBLChkDate']),
//       returnStatus: json['returnStatus'] as int?,
//       error: safeString(json['error']),
//     );
//   }
// }