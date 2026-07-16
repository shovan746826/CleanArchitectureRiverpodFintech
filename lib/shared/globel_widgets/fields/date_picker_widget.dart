
import 'dart:io';

import 'package:flutter/cupertino.dart';
import '../buttons/common_button.dart';

class DatePicker {
  static Future<dynamic> datePiker({
    BuildContext? context, 
    DateTime? initialDateTime,
    DateTime? minimumDate,
    DateTime? maximumDate,
    required int minimumYear,
    required int? maximumYear,
    required void Function(DateTime) onDateTimeChanged,
    required VoidCallback onPressed,
    }) {
    return showCupertinoModalPopup(
    barrierDismissible: false,
    context: context!,
    builder: (_) => SafeArea(
      // minimum: EdgeInsets.only(bottom: 10),
      child: Container(
        height:  Platform.isIOS ? 350 : 300,
        color: Color.fromARGB(255, 255, 255, 255),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // ignore: sized_box_for_whitespace
            Container(
              height: 200,
              child: CupertinoDatePicker(
                minimumDate: maximumDate,
                maximumDate: maximumDate,
                mode: CupertinoDatePickerMode.date,
                  minimumYear: minimumYear,
                  dateOrder: DatePickerDateOrder.dmy,
                  maximumYear: maximumYear,
                  initialDateTime: initialDateTime,
                  onDateTimeChanged: onDateTimeChanged,
              ),
            ),
            SizedBox(height: 8,),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CommonButton(
                width: MediaQuery.of(context).size.width,
                text: "Done",
                onPressed: onPressed,
              ),
            ),
            SizedBox(
              height: Platform.isIOS ? 25 : 0,
            ),
           ],
         ),
       ),
    ),
   );
  }
}
