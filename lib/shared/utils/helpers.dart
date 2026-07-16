import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/logger.dart';

void scrollToDropdown(GlobalKey key) {
    Future.delayed(const Duration(milliseconds: 250), () {
      final context = key.currentContext;
      if (context == null) return;
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        alignment: 0.35, 
      );
    });
  }

String issueDateFormat(date) {
    return DateFormat('dd-MMM-yyyy').format(date);
}

String veriffDateFormat(String? date) {
  if (date == null || date.isEmpty) return '';
  final dateTime = DateTime.parse(date);
  return DateFormat('yyyy-MM-dd').format(dateTime);
}

DateTime saveRemitterTimeDate() {
  String formattedDateTime = DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").format(DateTime.now());
  Logger(key: "DateTime : ", value: formattedDateTime);
  return DateTime.parse(formattedDateTime);
}

double payAmount({
  required String equiAmount,
  required String encashedPointAmount,
  required String encashedPoint,
  required String equiCommission,
  required String cardCharge,
}) {
  double parseDouble(String value) => double.tryParse(value) ?? 0.0;
  double equiAmounts = parseDouble(equiAmount);
  double encashedPointAmounts = parseDouble(encashedPointAmount);
  double encashedPoints = parseDouble(encashedPoint);
  double equiCommissions = parseDouble(equiCommission);
  double cardCharges = parseDouble(cardCharge);
  double commission = cardCharges + equiCommissions;
  double total = (equiAmounts + commission) - encashedPointAmounts;
  Logger(key: "cardCharges", value: cardCharges);
  Logger(key: "commission", value: commission);
  Logger(key: "total cardCharges & commission ", value: total);
  return double.parse(total.toStringAsFixed(2));
}

Future<void> launchWebUrlUrl(BuildContext context, {required String appUrl} ) async {
  final Uri aboutUsUrl = Uri.parse(appUrl);
  try {
    final canLaunch = await canLaunchUrl(aboutUsUrl);
    if (!canLaunch) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open About Us page'),
        ),
      );
      return;
    }
    await launchUrl(
      aboutUsUrl,
      mode: LaunchMode.externalApplication,
    );
  } catch (e) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Could not open link: $e'),
      ),
    );
  }
}

String? validatePasscode(String? value) {
  final passcode = value?.trim() ?? '';
  if (passcode.isEmpty) {
    return 'Please enter your passcode';
  }
  if (!RegExp(r'^\d+$').hasMatch(passcode)) {
    return 'Passcode must contain numbers only';
  }
  if (passcode.length != 6) {
    return 'Passcode must be exactly 6 digits';
  }
  if (RegExp(r'^(\d)\1{5}$').hasMatch(passcode)) {
    return 'Passcode cannot contain the same digit repeatedly';
  }
  const weakPasscodes = {
    '012345', '123456', '234567', '345678', '456789',
    '987654', '876543', '765432', '654321', '543210',
  };
  if (weakPasscodes.contains(passcode)) {
    return 'Please choose a less predictable passcode';
  }
  if (RegExp(r'^(\d{2})\1{2}$').hasMatch(passcode) ||
      RegExp(r'^(\d{3})\1$').hasMatch(passcode)) {
    return 'Please avoid repeated number patterns';
  }
  return null;
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    return newValue.copyWith(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}

class RemoveCallingCodeFormatter extends TextInputFormatter {
  RemoveCallingCodeFormatter(this.callingCode);
  final String callingCode;
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String text = newValue.text;
    final code = callingCode.replaceAll('+', '');
    if (code.isNotEmpty && text.startsWith(code) && text.length > code.length) {
      text = text.substring(code.length);
    }
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
