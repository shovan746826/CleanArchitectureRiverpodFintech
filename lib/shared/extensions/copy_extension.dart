import 'package:flutter/services.dart';

extension CopyExtension on String {
  Future<void> copy() async {
    await Clipboard.setData(ClipboardData(text: this));
  }
}