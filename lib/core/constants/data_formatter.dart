

import 'package:flutter/services.dart';

class SingleDotInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Allow digits and only one dot
    String newText = newValue.text;

    if (newText.contains('.') &&
        newText.indexOf('.') != newText.lastIndexOf('.')) {
      // If more than one dot exists, return old value
      return oldValue;
    }

    // Allow only digits and dot
    final valid = RegExp(r'^\d*\.?\d*$');
    if (!valid.hasMatch(newText)) {
      return oldValue;
    }

    return newValue;
  }
}

class SenderAmountInputFormater extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final t = newValue.text;
    if (t.isEmpty) return newValue;
    // digits + optional dot + up to 2 decimals
    final reg = RegExp(r'^\d+(\.\d{0,2})?$');
    return reg.hasMatch(t) ? newValue : oldValue;
  }
}


class ReceiverAmountInputFormater extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final t = newValue.text;
    if (t.isEmpty) return newValue;
    // allows: "10", "10.", "10.0", "10.00"
    // blocks: "10.1", "10.01", "10.10"
    final reg = RegExp(r'^\d+(\.(0{0,2})?)?$');
    return reg.hasMatch(t) ? newValue : oldValue;
  }

}