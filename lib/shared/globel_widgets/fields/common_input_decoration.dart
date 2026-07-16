import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';

InputDecoration commonPillInputDecoration(
  BuildContext context, {
  String? hintText,
  TextStyle? hintStyle,
  Widget? prefixIcon,
  Widget? suffixIcon,
  BoxConstraints? prefixIconConstraints,
  BoxConstraints? suffixIconConstraints,
  EdgeInsetsGeometry contentPadding =
      const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
  double borderRadius = AppConstants.appTextFieldBorder,
  String? errorText,
  TextStyle? errorStyle,
  bool filled = true,
  Color fillColor = Colors.white,
  Color? enabledBorderColor,
  Color? focusedBorderColor,
  Color? errorBorderColor,
  double enabledBorderWidth = 1,
  double focusedBorderWidth = 1.5,
  double errorBorderWidth = 1.5,
  bool isDense = true,
}) {
  final theme = Theme.of(context);
  final radius = BorderRadius.circular(borderRadius);

  final enabledBorder = OutlineInputBorder(
    borderRadius: radius,
    borderSide: BorderSide(
      color: enabledBorderColor ?? theme.dividerColor,
      width: enabledBorderWidth,
    ),
  );

  final focusedBorder = OutlineInputBorder(
    borderRadius: radius,
    borderSide: BorderSide(
      color: focusedBorderColor ?? theme.colorScheme.primary,
      width: focusedBorderWidth,
    ),
  );

  final errorBorder = OutlineInputBorder(
    borderRadius: radius,
    borderSide: BorderSide(
      color: errorBorderColor ?? theme.colorScheme.error,
      width: errorBorderWidth,
    ),
  );

  return InputDecoration(
    hintText: hintText,
    hintStyle: hintStyle,
    prefixIcon: prefixIcon,
    prefixIconConstraints: prefixIconConstraints,
    suffixIcon: suffixIcon,
    suffixIconConstraints: suffixIconConstraints,
    filled: filled,
    fillColor: fillColor,
    enabledBorder: enabledBorder,
    focusedBorder: focusedBorder,
    errorBorder: errorBorder,
    focusedErrorBorder: errorBorder,
    border: enabledBorder,
    isDense: isDense,
    errorText: errorText,
    errorStyle: errorStyle,
    contentPadding: contentPadding,
  );
}

