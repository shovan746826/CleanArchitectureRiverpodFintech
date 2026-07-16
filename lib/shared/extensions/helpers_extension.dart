import 'package:flutter/material.dart';


extension CleanCodeExtension on String {
  String removeDashAndZero() {
    final parts = split('-');
    if (parts.length < 2) return this;
    final prefix = parts.first;
    final number = parts.last.replaceFirst(RegExp(r'^0+'), '');
    return prefix + (number.isEmpty ? '0' : number);
  }
}



extension RouteArgs on RouteSettings {
  T? getArgs<T>() {
    return arguments as T?;
  }
}

// Use example final args = settings.getArgs<TransferSuccessArgs>(); 



extension MoneyCleaner on dynamic {
  String removeMoneyFormat() {
    return this.replaceAll(',', '').trim();
  }
}


extension RateExtractor on String {
  double? get toRate {
    final regex = RegExp(r'\[(\d+(\.\d+)?)\]');
    final match = regex.firstMatch(this);

    if (match != null) {
      return double.tryParse(match.group(1)!);
    }
    return null;
  }
}


extension CleanBankName on String {
  String get cleanName {
    // return replaceAll(RegExp(r'\s*\(.*?\)\s*\[.*?\]'), '').trim();
    return replaceAll(RegExp(r'\s*(\([^)]*\)|\[[^\]]*\])'), '').trim();
  }
}


extension DeliveryTime on String {
  String get deliveryMessage {
    final text = toUpperCase();

    if (text.contains("1 MINUTE SERVICE") || text.contains("REAL TIME")) {
      return "";
    } else {
      return "";
    }
  }
}


extension StringCapitalize on String {
  String capitalize() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }
}


extension TransferTypeExtension on String {
  String checkBeneType (){
    try{
      final data = this;
      final rowData = data.replaceAll(" ", "").toLowerCase().trim();
     // Logger(key: "rowData", value: rowData);
      final checkSearch = rowData.contains("necpaytonecpay");
      // ignore: unnecessary_brace_in_string_interps
      return checkSearch == true ? "Wallet Transfer":  "Remittance \n${this}";
    }catch(e){
       return this;
    }
  }
}