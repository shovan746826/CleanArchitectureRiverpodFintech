import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:new_clean_architecture_riverpod_fintech/shared/globel_widgets/fields/common_text_field.dart';


class PhoneNumberField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final ValueChanged<String>? onChanged;
  /// When set, shown as a dial-code prefix (e.g. `+357`).
  final String? callingCode;
  final String? errorText;
  final FormFieldValidator<String>? validator;
  final AutovalidateMode? autovalidateMode;

  const PhoneNumberField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.errorText,
    this.onChanged,
    this.callingCode,
    this.validator,
    this.autovalidateMode,
  });
  Widget _buildPhoneField(BuildContext context,) {
    // final resolvedErrorText = errorText ?? liveErrorText;
    final code = callingCode?.trim() ?? '';
    final hasCallingCode = code.isNotEmpty;

    return CommonTextField(
      prefixIcon: Icon(Icons.abc),
      controller: controller,
      hintText: hintText ?? 'XXXXXXXXXXX',
      labelText: labelText,
      keyboardType: TextInputType.phone,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly,],
      maxLength: 15,
      hideLengthCounter: true,
      onChanged: onChanged,
      autovalidateMode: autovalidateMode,
      validator: validator,
      rawPrefixWidget: hasCallingCode
          ? IntrinsicHeight(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Center(
                      child: Text(
                        code,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Theme.of(context).textTheme.bodyLarge?.color,
                            ),
                      ),
                    ),
                  ),
                  VerticalDivider(
                    width: 1,
                    thickness: 1,
                    color: Theme.of(context).dividerColor,
                  ),
                ],
              ),
            )
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
   return _buildPhoneField(context);
  }
}