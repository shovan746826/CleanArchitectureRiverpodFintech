import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppHalpers {


  void hideKeyboard(BuildContext context) {
    FocusScope.of(context).unfocus();
  }





static Future<void> copyToClipboard({
  required BuildContext context,
  required String text,
  String message = "Copied to clipboard",
}) async {
  await Clipboard.setData(ClipboardData(text: text));
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
    
}





