import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/constants/data_formatter.dart';
import '../../../core/theme/app_colors.dart';

class RateCalculatorTextField extends StatelessWidget {
  const RateCalculatorTextField({
    super.key,
    required this.controller,
    required this.theme,
    required this.fieldtype,
    required this.fontSize,
    required this.onChanged
  });

  final TextEditingController? controller;
  final ThemeData theme;
  final double fontSize;
  final bool fieldtype; // sender = false, receiver = true
  final void Function(String)? onChanged;



  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      onChanged: onChanged,
      
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp("[0-9.]")),
        LengthLimitingTextInputFormatter(7),
        SingleDotInputFormatter(),
        if (fieldtype)...[
          ReceiverAmountInputFormater(),
        ]else...[
          SenderAmountInputFormater(),
        ]
      ],
      style: theme.textTheme.displaySmall?.copyWith(
      color: AppColors.activeText,
      fontSize: fontSize,
       fontWeight: FontWeight.w900,
      ),
      decoration: InputDecoration(
        hintText: "0.0",
        border: InputBorder.none,
        isDense: true,
        contentPadding: EdgeInsets.zero,
      ),
    );
  }
}