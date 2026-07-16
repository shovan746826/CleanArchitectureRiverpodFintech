

import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime {
  String toRemittanceDate() {
    return DateFormat('dd-MMM-yy hh:mm a').format(this);
  }
}